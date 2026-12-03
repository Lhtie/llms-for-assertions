import os
import pathlib
os.environ.setdefault("USER", "chtc")
os.environ.setdefault("LOGNAME", os.environ["USER"])
os.environ.setdefault("USERNAME", os.environ["USER"])
os.environ.setdefault("TORCHINDUCTOR_CACHE_DIR", os.path.abspath("./.torchinductor"))
pathlib.Path(os.environ["TORCHINDUCTOR_CACHE_DIR"]).mkdir(parents=True, exist_ok=True)

from time import sleep

modelpaths = {
    "ds7": "deepseek-coder-6.7b-instructD",
    "mc7": "Magicoder-S-DS-6.7B",
    "oc7": "OpenCodeInterpreter-DS-6.7B",
    "qw32": "Qwen2.5-Coder-32B-Instruct",
    "ds-r1-32": "DeepSeek-R1-Distill-Qwen-32B",
    "devstral24": "Devstral-Small-2-24B-Instruct-2512",
    "muse30": "meta-models/Muse-Glimmer-30B",
    "gpt-oss-20": "gpt-oss-20b",
    "gpt3": "gpt-3.5-turbo",
    "gpt4": "gpt-4.1",
    "gpt5": "gpt-5.5",
    "gpt-oss": "gpt-oss-120b",
    "gpt-oss-api": "openai/gpt-oss-120b",
    "qw25-coder-api": "@cf/qwen/qwen2.5-coder-32b-instruct",
    "qw3-235b": "Qwen/Qwen3-235B-A22B-Instruct-2507-tput",
    "claude-sonnet": "claude-sonnet-4-6",
    "claude-opus": "claude-opus-4-8",
}


def is_api_model(mkey):
    return (
        mkey.startswith(("gpt3", "gpt4", "gpt5"))
        or is_together_api_model(mkey)
        or is_cloudflare_api_model(mkey)
    )


def is_reasoning_api_model(mkey):
    return mkey.startswith("gpt5")


def normalize_openai_chat_kwargs(mkey, kwargs):
    if is_reasoning_api_model(mkey):
        if "max_tokens" in kwargs:
            kwargs["max_completion_tokens"] = kwargs.pop("max_tokens")
        kwargs.pop("temperature", None)
    return kwargs


def is_together_api_model(mkey):
    return mkey in {"gpt-oss-api", "qw3-235b", "muse30"}


def is_cloudflare_api_model(mkey):
    return mkey == "qw25-coder-api"


def is_vllm_model(mkey):
    return mkey in {"gpt-oss", "gpt-oss-20", "ds-r1-32", "devstral24"}


def is_claude_code_model(mkey):
    return mkey.startswith("claude")


def _load_transformers():
    import torch
    from transformers import (
        AutoModelForCausalLM,
        AutoModelForSequenceClassification,
        AutoTokenizer,
    )

    return torch, AutoModelForCausalLM, AutoModelForSequenceClassification, AutoTokenizer


def validate_devstral_dependencies():
    """Check configuration support before loading any Devstral GPU weights."""
    from importlib.metadata import version, PackageNotFoundError
    remedy = 'Install requirements.txt in the Python environment running this script.'
    try:
        from transformers.models.auto.configuration_auto import CONFIG_MAPPING
        from packaging.version import Version
        if not all(name in CONFIG_MAPPING for name in ("mistral3", "ministral3")):
            raise RuntimeError(f'Transformers {version("transformers")} lacks ministral3. {remedy}')
        if Version(version("vllm")) < Version("0.20.0"):
            raise RuntimeError(f'This Devstral configuration requires vLLM >= 0.20.0. {remedy}')
        if Version(version("mistral-common")) < Version("1.11.0"):
            raise RuntimeError(f'Devstral requires mistral-common >= 1.11.0 in this environment. {remedy}')
    except (ImportError, PackageNotFoundError) as exc:
        raise RuntimeError(f'Missing Devstral inference dependencies. {remedy}') from exc


def load_model(mkey, modelpaths=None, task="causal_lm", vllm_overrides=None):
    if mkey == "devstral24":
        validate_devstral_dependencies()
    paths = modelpaths
    if paths is None:
        paths = globals().get("modelpaths")
    mpath = paths[mkey]
    if not is_api_model(mkey) and os.environ.get("LOCAL_LLM_MKEY") == mkey:
        mpath = os.environ.get("LOCAL_LLM_MODEL_PATH", mpath)

    if is_api_model(mkey):
        from openai import OpenAI

        if is_cloudflare_api_model(mkey):
            api_key = os.environ.get("CLOUDFLARE_API_TOKEN")
            account_id = os.environ.get("CLOUDFLARE_ACCOUNT_ID")
            try:
                import keysecrets
            except ImportError:
                keysecrets = None
            if keysecrets is not None:
                api_key = api_key or getattr(keysecrets, "cloudflare_api_token", None)
                account_id = account_id or getattr(keysecrets, "cloudflare_account_id", None)
            if not api_key or not account_id:
                raise RuntimeError(
                    "qw25-coder-api uses Cloudflare Workers AI. Set both "
                    "cloudflare_api_token and cloudflare_account_id in keysecrets.py, "
                    "or set CLOUDFLARE_API_TOKEN and CLOUDFLARE_ACCOUNT_ID."
                )
            oai_client = OpenAI(
                api_key=api_key,
                base_url=(
                    "https://api.cloudflare.com/client/v4/accounts/"
                    f"{account_id}/ai/v1"
                ),
            )
        elif is_together_api_model(mkey):
            api_key = os.environ.get("TOGETHER_API_KEY")
            if not api_key:
                from keysecrets import together_key
                api_key = together_key
            oai_client = OpenAI(
                api_key=api_key,
                base_url="https://api.together.ai/v1",
            )
        else:
            from keysecrets import oai_key

            oai_client = OpenAI(api_key=oai_key)

        tokenizer = None
        def model(msgdict, **k):
            if mkey == "muse30":
                msgdict = [dict(message) for message in msgdict]
                system = next((message for message in msgdict if message.get("role") == "system"), None)
                if system is None:
                    msgdict.insert(0, {"role": "system", "content": "Reasoning strength: xhigh."})
                else:
                    system["content"] = "Reasoning strength: xhigh.\n\n" + system.get("content", "")
                # Muse's chat endpoint requires a JSON boolean, not integer 1.
                if "logprobs" in k:
                    k["logprobs"] = bool(k["logprobs"])
                    k.pop("top_logprobs", None)
            if is_reasoning_api_model(mkey):
                k.setdefault("reasoning_effort", "medium")
                k = normalize_openai_chat_kwargs(mkey, k)
            return oai_client.chat.completions.create(
                messages=msgdict,
                model=mpath,
                **k,
            )
        model.client = oai_client
        model.model_name = mpath
        devices = None
    elif is_vllm_model(mkey):
        try:
            from vllm import LLM
        except ImportError as e:
            raise ImportError("vllm is required") from e

        llm_kwargs = {
            "model": mpath,
            "tensor_parallel_size": 2,
            "dtype": "bfloat16",
            "max_model_len": 65536,
            "hf_overrides": {
                "dtype": "bfloat16",
                "torch_dtype": "bfloat16",
            },
        }
        if mkey != "gpt-oss":
            # Preserve the existing GPT-OSS-120B defaults. Other backbones may
            # ship quantized weights; honor their config.
            llm_kwargs = {
                "model": mpath,
                "tensor_parallel_size": 2,
                "dtype": "auto",
                "max_model_len": 32768,
            }
        if mkey == "devstral24":
            # The official checkpoint is FP8; do not overwrite its text
            # architecture or quantization with GPT-OSS's BF16 overrides.
            llm_kwargs.update(max_num_seqs=1, enforce_eager=True)
        # Explicit caller overrides; ordinary generation keeps its original defaults.
        if vllm_overrides:
            llm_kwargs.update(vllm_overrides)
        if os.environ.get("LOCAL_LLM_MKEY") == mkey:
            import json
            llm_kwargs.update(json.loads(os.environ.get("LOCAL_LLM_VLLM_KWARGS", "{}")))
        model = LLM(**llm_kwargs)
        tokenizer = model.get_tokenizer()
        devices = None
    elif is_claude_code_model(mkey):
        from utils.claude_code_client import ClaudeCodeClient

        tokenizer = None
        model = ClaudeCodeClient(model_name=mpath)
        devices = None
    elif task == "sequence_classification":
        torch, _, AutoModelForSequenceClassification, AutoTokenizer = _load_transformers()
        tokenizer = AutoTokenizer.from_pretrained(mpath)
        model = AutoModelForSequenceClassification.from_pretrained(
            mpath,
            torch_dtype=torch.bfloat16,
            device_map="auto",
        )
        model.eval()
        devices = {p.device for p in model.parameters()}
    elif task == "causal_lm":
        torch, AutoModelForCausalLM, _, AutoTokenizer = _load_transformers()
        tokenizer = AutoTokenizer.from_pretrained(mpath)
        model = AutoModelForCausalLM.from_pretrained(
            mpath,
            torch_dtype=torch.bfloat16,
            device_map="auto",
        )
        model.eval()
        devices = {p.device for p in model.parameters()}
    else:
        raise ValueError(f"Unsupported task: {task}")

    return tokenizer, model, devices


def move_inputs_to_model(inputs, model, devices):
    if devices is None:
        return inputs
    return inputs.to(model.device)


def run_model(mkey, model, tokenizer, devices, prompt, temp=0.0, max_tokens=1024):
    if os.environ.get("LOCAL_LLM_MKEY") == mkey:
        max_tokens = int(os.environ.get("LOCAL_LLM_MAX_TOKENS", max_tokens))
    if is_api_model(mkey):
        inputs = prompt
    elif is_claude_code_model(mkey):
        inputs = prompt
    elif is_vllm_model(mkey):
        inputs = tokenizer.apply_chat_template(
            prompt,
            tokenize=False,
            add_generation_prompt=True,
        )
    else:
        inputs = tokenizer.apply_chat_template(
            prompt,
            return_tensors="pt",
            add_generation_prompt=True
        )
    inputs = move_inputs_to_model(inputs, model, devices)
    
    if is_api_model(mkey):
        sleep(1)
        outputs = model(inputs, max_tokens=max_tokens, temperature=temp)
        return outputs.choices[0].message.content
    if is_vllm_model(mkey):
        from vllm import SamplingParams

        outputs = model.generate(
            prompts=[inputs],
            sampling_params=SamplingParams(
                temperature=temp,
                max_tokens=max_tokens,
            ),
        )
        text = outputs[0].outputs[0].text
        if mkey in {"ds-r1-32", "gpt-oss-20"}:
            text = text.rsplit("</think>", 1)[-1]
        return text
    if is_claude_code_model(mkey):
        return model.generate(inputs, temp=temp, max_tokens=max_tokens)

    outputs = model.generate(
        inputs,
        max_new_tokens=max_tokens,
        do_sample=True,
        pad_token_id=tokenizer.eos_token_id,
        eos_token_id=tokenizer.eos_token_id,
        temperature=temp,
    )
    return tokenizer.decode(outputs[0][len(inputs[0]) :], skip_special_tokens=True)
