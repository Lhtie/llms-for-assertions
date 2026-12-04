import math
import os
import json
import re

from llm import (
    is_api_model,
    is_claude_code_model,
    is_vllm_model,
    load_model,
    move_inputs_to_model,
)
from prompting import transform


configs = {
    "java": {
        "mkey": os.environ.get("PROBCHECKER_MKEY", "gpt-oss"),
        "model": None,
        "onemsg": False,
        "mode": "default",
    }
}


def split_raw_responses(text):
    # Empty answers still occupy candidate indices. Only remove the empty
    # fragment AFTER the final separator; long Java comment rulers are not
    # candidate separators.
    if not text:
        return []
    chunks = re.split(r"(?m)^-{20}[ \t]*\r?$", text)
    if len(chunks) > 1 and not chunks[-1].strip():
        chunks.pop()
    return [chunk.strip() for chunk in chunks]


def align_logprob_scores(responses, scores, required_mask=None):
    """Recover legacy caches which dropped empty-answer slots; never invent scores."""
    if not isinstance(scores, list):
        return None
    if len(scores) == len(responses):
        return scores
    if len(scores) == sum(bool(response) for response in responses):
        existing = iter(scores)
        return [next(existing) if response else summarize_logprobs([])
                for response in responses]
    # Older splitting also cut long Java comment rulers into fragments. Scores
    # of untouched answers can still be recovered exactly. A fragmented answer
    # cannot be rescored by summing fragments: its conditioning was different.
    counts = [sum(bool(part.strip()) for part in response.split('-' * 20))
              for response in responses]
    if required_mask is not None and len(scores) == sum(counts):
        aligned, offset = [], 0
        for needed, count in zip(required_mask, counts):
            if count > 1 and needed:
                return None
            if count == 1:
                aligned.append(scores[offset])
            else:
                missing = summarize_logprobs([])
                if count > 1:
                    missing['score_missing_reason'] = 'legacy_fragmented_response_without_extracted_assertion'
                aligned.append(missing)
            offset += count
        return aligned
    return None


def usable_logprob_scores(responses, scores, required_mask=None):
    if not isinstance(scores, list) or len(scores) != len(responses):
        return False
    try:
        required_mask = required_mask if required_mask is not None else [True] * len(responses)
        return all(not needed or not response or math.isfinite(float(score['avg_logprob']))
                   for response, score, needed in zip(responses, scores, required_mask))
    except (KeyError, TypeError, ValueError):
        return False


def logprob_path(raw_result_path):
    return os.fspath(raw_result_path) + ".logprob"


def write_logprob_file(path, scores):
    temporary = os.fspath(path) + f'.{os.getpid()}.tmp'
    with open(temporary, "w", encoding="utf-8") as fd:
        json.dump(scores, fd, indent=2)
        fd.write("\n")
    os.replace(temporary, path)


def read_logprob_file(path):
    with open(path, encoding="utf-8") as fd:
        return json.load(fd)


def format_prompt_text(tokenizer, prompt):
    return tokenizer.apply_chat_template(
        prompt,
        tokenize=False,
        add_generation_prompt=True,
    )


def is_api_logprob_model(mkey):
    return mkey == "gpt-oss-api"


def format_api_prompt_text(prompt):
    parts = []
    for message in prompt:
        role = message.get("role", "user")
        content = message.get("content", "")
        parts.append(f"{role}: {content}")
    parts.append("assistant:")
    return "\n\n".join(parts)


def token_logprob_value(entry, token_id):
    if entry is None:
        return None
    if isinstance(entry, dict):
        value = entry.get(token_id)
        if value is None:
            value = entry.get(str(token_id))
        if value is None:
            return None
        if hasattr(value, "logprob"):
            return float(value.logprob)
        if isinstance(value, (tuple, list)):
            return float(value[0])
        return float(value)
    if hasattr(entry, "logprob"):
        return float(entry.logprob)
    return float(entry)


def score_vllm_response(model, tokenizer, prompt, response):
    from vllm import SamplingParams

    prompt_text = format_prompt_text(tokenizer, prompt)
    full_text = prompt_text + response
    prompt_len = len(tokenizer.encode(prompt_text, add_special_tokens=False))

    outputs = model.generate(
        prompts=[full_text],
        sampling_params=SamplingParams(
            temperature=0.0,
            max_tokens=1,
            prompt_logprobs=1,
        ),
    )
    output = outputs[0]
    token_ids = output.prompt_token_ids
    prompt_logprobs = output.prompt_logprobs

    logprobs = []
    for idx in range(prompt_len, len(token_ids)):
        lp = token_logprob_value(prompt_logprobs[idx], token_ids[idx])
        if lp is not None:
            logprobs.append(lp)

    return summarize_logprobs(logprobs)


def score_hf_response(model, tokenizer, devices, prompt, response):
    import torch

    prompt_text = format_prompt_text(tokenizer, prompt)
    full_text = prompt_text + response
    prompt_ids = tokenizer(prompt_text, return_tensors="pt", add_special_tokens=False).input_ids
    full_ids = tokenizer(full_text, return_tensors="pt", add_special_tokens=False).input_ids
    prompt_len = prompt_ids.shape[1]

    if full_ids.shape[1] <= prompt_len:
        return summarize_logprobs([])

    full_ids = full_ids.to(model.device)
    with torch.no_grad():
        logits = model(full_ids).logits
        log_probs = torch.log_softmax(logits[:, :-1, :], dim=-1)

    token_logprobs = []
    for token_idx in range(prompt_len, full_ids.shape[1]):
        lp = log_probs[0, token_idx - 1, full_ids[0, token_idx]]
        token_logprobs.append(float(lp.item()))

    return summarize_logprobs(token_logprobs)


def get_completion_logprobs(choice):
    logprobs = getattr(choice, "logprobs", None)
    if logprobs is None and isinstance(choice, dict):
        logprobs = choice.get("logprobs")
    if logprobs is None:
        return [], [], []

    if isinstance(logprobs, dict):
        tokens = logprobs.get("tokens") or []
        token_logprobs = logprobs.get("token_logprobs") or []
        text_offset = logprobs.get("text_offset") or []
    else:
        tokens = getattr(logprobs, "tokens", None) or []
        token_logprobs = getattr(logprobs, "token_logprobs", None) or []
        text_offset = getattr(logprobs, "text_offset", None) or []
    return tokens, token_logprobs, text_offset


def get_prompt_logprob_payload(outputs):
    prompt_payload = getattr(outputs, "prompt", None)
    if prompt_payload is None and isinstance(outputs, dict):
        prompt_payload = outputs.get("prompt")
    if not prompt_payload:
        return None
    if isinstance(prompt_payload, list):
        return prompt_payload[0] if prompt_payload else None
    return prompt_payload


def get_payload_text_and_logprobs(payload):
    if payload is None:
        return "", [], [], []

    if isinstance(payload, dict):
        text = payload.get("text") or ""
        logprobs = payload.get("logprobs") or {}
    else:
        text = getattr(payload, "text", "") or ""
        logprobs = getattr(payload, "logprobs", None) or {}

    if isinstance(logprobs, dict):
        tokens = logprobs.get("tokens") or []
        token_logprobs = logprobs.get("token_logprobs") or []
        text_offset = logprobs.get("text_offset") or []
    else:
        tokens = getattr(logprobs, "tokens", None) or []
        token_logprobs = getattr(logprobs, "token_logprobs", None) or []
        text_offset = getattr(logprobs, "text_offset", None) or []

    return text, tokens, token_logprobs, text_offset


def logprobs_for_text_span(text, tokens, token_logprobs, text_offset, target):
    if not target:
        return []

    start = text.rfind(target) if text else -1
    if start < 0:
        return []
    end = start + len(target)

    if text_offset:
        return [
            float(lp)
            for lp, offset in zip(token_logprobs, text_offset)
            if lp is not None and start <= offset < end
        ]

    logprobs = []
    offset = 0
    for token, lp in zip(tokens, token_logprobs):
        token_text = str(token)
        token_start = offset
        token_end = offset + len(token_text)
        if lp is not None and token_end > start and token_start < end:
            logprobs.append(float(lp))
        offset = token_end
    return logprobs


def score_api_chat_response(model, prompt, response):
    prompt_text = format_api_prompt_text(prompt)
    full_text = prompt_text + response
    messages = [{"role": "user", "content": full_text}]
    try:
        outputs = model.client.chat.completions.create(
            model=model.model_name,
            messages=messages,
            max_tokens=1,
            logprobs=True,
            top_logprobs=1,
            extra_body={"echo": True},
        )
    except Exception:
        outputs = model.client.chat.completions.create(
            model=model.model_name,
            messages=messages,
            max_tokens=1,
            logprobs=True,
            extra_body={"echo": True},
        )
    payload = get_prompt_logprob_payload(outputs)
    text, tokens, token_logprobs, text_offset = get_payload_text_and_logprobs(payload)
    return summarize_logprobs(
        logprobs_for_text_span(text, tokens, token_logprobs, text_offset, response)
    )


def score_api_completion_response(model, prompt, response):
    prompt_text = format_api_prompt_text(prompt)
    full_text = prompt_text + response
    response_start = len(prompt_text)
    response_end = len(full_text)

    try:
        outputs = model.client.completions.create(
            model=model.model_name,
            prompt=full_text,
            max_tokens=1,
            logprobs=1,
            echo=True,
        )
    except Exception:
        outputs = model.client.completions.create(
            model=model.model_name,
            prompt=full_text,
            max_tokens=1,
            logprobs=True,
            echo=True,
        )
    choice = outputs.choices[0]
    _, token_logprobs, text_offset = get_completion_logprobs(choice)

    logprobs = []
    for lp, offset in zip(token_logprobs, text_offset):
        if lp is not None and response_start <= offset < response_end:
            logprobs.append(float(lp))
    return summarize_logprobs(logprobs)


def score_api_response(mkey, model, prompt, response):
    if not is_api_logprob_model(mkey):
        raise NotImplementedError(f"{mkey} does not expose token logprobs for probchecker")

    try:
        return score_api_chat_response(model, prompt, response)
    except Exception as e:
        raise RuntimeError(
            "API prob scoring failed for chat. Together's gpt-oss chat API accepts "
            "logprobs but may not expose prompt logprobs; the completions endpoint "
            "does not support openai/gpt-oss-120b."
        ) from e


def summarize_logprobs(logprobs):
    if not logprobs:
        return {
            "sum_logprob": None,
            "avg_logprob": None,
            "num_tokens": 0,
            "perplexity": None,
        }

    total = sum(logprobs)
    avg = total / len(logprobs)
    return {
        "sum_logprob": total,
        "avg_logprob": avg,
        "num_tokens": len(logprobs),
        "perplexity": math.exp(-avg),
    }


def get_generated_token_logprobs(choice):
    logprobs = getattr(choice, "logprobs", None)
    if logprobs is None and isinstance(choice, dict):
        logprobs = choice.get("logprobs")
    if logprobs is None:
        return []

    # Together returns tokens/token_logprobs rather than OpenAI's content list.
    together_values = (logprobs.get("token_logprobs") if isinstance(logprobs, dict)
                       else getattr(logprobs, "token_logprobs", None))
    if together_values is not None:
        return [float(value) for value in together_values if value is not None]

    content = logprobs.get("content") if isinstance(logprobs, dict) else getattr(logprobs, "content", None)
    if not content:
        return []

    vals = []
    for item in content:
        lp = item.get("logprob") if isinstance(item, dict) else getattr(item, "logprob", None)
        if lp is not None:
            vals.append(float(lp))
    return vals


def get_choice_message_content(choice):
    message = getattr(choice, "message", None)
    if message is None and isinstance(choice, dict):
        message = choice.get("message")
    if message is None:
        text = getattr(choice, "text", None)
        if text is None and isinstance(choice, dict):
            text = choice.get("text")
        return text or ""
    if isinstance(message, dict):
        return message.get("content") or ""
    return getattr(message, "content", "") or ""


def generate_api_with_logprobs(model, prompt, temp=0.0, max_tokens=1024):
    try:
        outputs = model(
            prompt,
            max_tokens=max_tokens,
            temperature=temp,
            logprobs=True,
            top_logprobs=1,
        )
    except Exception:
        outputs = model(
            prompt,
            max_tokens=max_tokens,
            temperature=temp,
            logprobs=True,
        )
    choice = outputs.choices[0]
    response = get_choice_message_content(choice)
    scores = summarize_logprobs(get_generated_token_logprobs(choice))
    if getattr(model, "model_name", "") == "meta-models/Muse-Glimmer-30B" and not scores["num_tokens"]:
        raise RuntimeError(
            "Together Muse returned no generation logprobs; cannot run no-conf/logprob "
            "selection on these candidates. Do not substitute fabricated scores."
        )
    return response, scores


def generate_vllm_with_logprobs(model, tokenizer, prompt, temp=0.0, max_tokens=1024):
    from vllm import SamplingParams

    prompt_text = format_prompt_text(tokenizer, prompt)
    outputs = model.generate(
        prompts=[prompt_text],
        sampling_params=SamplingParams(
            temperature=temp,
            max_tokens=max_tokens,
            logprobs=1,
        ),
    )
    output = outputs[0].outputs[0]
    logprobs = []
    for token_id, entry in zip(output.token_ids, output.logprobs or []):
        lp = token_logprob_value(entry, token_id)
        if lp is not None:
            logprobs.append(lp)
    return output.text, summarize_logprobs(logprobs)


def generate_hf_with_logprobs(mkey, model, tokenizer, devices, prompt, temp=0.0, max_tokens=1024):
    inputs = tokenizer.apply_chat_template(
        prompt,
        return_tensors="pt",
        add_generation_prompt=True,
    )
    inputs = move_inputs_to_model(inputs, model, devices)
    do_sample = temp is not None and temp > 0
    kwargs = {
        "max_new_tokens": max_tokens,
        "do_sample": do_sample,
        "pad_token_id": tokenizer.eos_token_id,
        "eos_token_id": tokenizer.eos_token_id,
    }
    if do_sample:
        kwargs["temperature"] = temp
    outputs = model.generate(inputs, **kwargs)
    response = tokenizer.decode(outputs[0][len(inputs[0]):], skip_special_tokens=True)
    return response, score_hf_response(model, tokenizer, devices, prompt, response)


def generate_with_logprobs(mkey, model, tokenizer, devices, prompt, temp=0.0, max_tokens=1024):
    if is_api_model(mkey):
        return generate_api_with_logprobs(model, prompt, temp=temp, max_tokens=max_tokens)
    if is_vllm_model(mkey):
        return generate_vllm_with_logprobs(model, tokenizer, prompt, temp=temp, max_tokens=max_tokens)
    if is_claude_code_model(mkey):
        response = model.generate(prompt, temp=temp, max_tokens=max_tokens)
        return response, summarize_logprobs([])
    return generate_hf_with_logprobs(mkey, model, tokenizer, devices, prompt, temp=temp, max_tokens=max_tokens)


def score_response(mkey, model, tokenizer, devices, prompt, response):
    if is_api_model(mkey):
        return score_api_response(mkey, model, prompt, response)
    if is_claude_code_model(mkey):
        raise NotImplementedError(f"{mkey} does not expose local token logits for probchecker")
    if is_vllm_model(mkey):
        return score_vllm_response(model, tokenizer, prompt, response)
    return score_hf_response(model, tokenizer, devices, prompt, response)


def load_prob_model(langid, mkey=None):
    config = configs[langid]
    if mkey is None:
        mkey = config["mkey"]
    if config["model"] is None or config.get("loaded_mkey") != mkey:
        paths = None
        if os.environ.get('PROBCHECKER_MODEL_PATH'):
            from llm import modelpaths
            paths = dict(modelpaths, **{mkey: os.environ['PROBCHECKER_MODEL_PATH']})
        load_kwargs = {"modelpaths": paths}
        if is_vllm_model(mkey):
            # Saved-response scoring is serial. Bound prefill workspace and avoid
            # graph capture, without truncating responses or reducing context.
            load_kwargs["vllm_overrides"] = {
                "max_num_seqs": 1,
                "enforce_eager": True,
                "enable_chunked_prefill": True,
                "max_num_batched_tokens": 512,
                "enable_prefix_caching": False,
            }
            # Optional experiment-only sizing; normal generation is unchanged.
            extra = json.loads(os.environ.get("PROBCHECKER_VLLM_KWARGS", "{}"))
            allowed = {"tensor_parallel_size", "max_model_len", "gpu_memory_utilization",
                       "distributed_executor_backend"}
            if not isinstance(extra, dict) or set(extra) - allowed:
                raise ValueError("Unsupported PROBCHECKER_VLLM_KWARGS")
            load_kwargs["vllm_overrides"].update(extra)
        tokenizer, model, devices = load_model(mkey, **load_kwargs)
        config["model"] = {
            "tokenizer": tokenizer,
            "model": model,
            "devices": devices,
        }
        config["loaded_mkey"] = mkey
    return config["model"]


def probcheck_file(code, langid, raw_result_path, mkey=None, mode=None, onemsg=None):
    config = configs[langid]
    mkey = mkey or config["mkey"]
    mode = mode or config["mode"]
    onemsg = config["onemsg"] if onemsg is None else onemsg

    raw_result_path = os.fspath(raw_result_path)
    recorded_path = logprob_path(raw_result_path)
    with open(raw_result_path, "r") as fd:
        responses = split_raw_responses(fd.read())
    extract_path = raw_result_path + '.extract'
    required_mask = [True] * len(responses)
    if os.path.isfile(extract_path):
        with open(extract_path) as fd:
            extracted = split_raw_responses(fd.read())
            expected = len(extracted)
            required_mask = [bool(assertion) for assertion in extracted]
        if len(responses) != expected:
            raise ValueError(f'Raw response count {len(responses)} does not match '
                             f'{expected} extracted candidates: {raw_result_path}')
    if os.path.exists(recorded_path):
        cached = read_logprob_file(recorded_path)
        aligned = align_logprob_scores(responses, cached, required_mask)
        if usable_logprob_scores(responses, aligned, required_mask):
            if aligned != cached:
                write_logprob_file(recorded_path, aligned)
            return aligned

    if not any(response and needed for response, needed in zip(responses, required_mask)):
        scores = [summarize_logprobs([]) for _ in responses]
        write_logprob_file(recorded_path, scores)
        return scores

    model_dict = load_prob_model(langid, mkey)
    tokenizer = model_dict["tokenizer"]
    model = model_dict["model"]
    devices = model_dict["devices"]
    prompt = transform(mkey, mode, tokenizer, code, langid, onemsg)

    scores = [
        score_response(mkey, model, tokenizer, devices, prompt, response)
        if response and needed else summarize_logprobs([])
        for response, needed in zip(responses, required_mask)
    ]
    write_logprob_file(recorded_path, scores)
    return scores
