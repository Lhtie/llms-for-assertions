#!/usr/bin/env python3
"""Fun2Spec-style iterative assertion generation for dispatched Java inputs."""

import argparse
import json
import os
from pathlib import Path
import re
import sys
import subprocess
import tempfile
import time
import io
from contextlib import redirect_stdout, redirect_stderr
from types import SimpleNamespace


# Running this file directly puts baseline/fun2spec, rather than the repository
# root, on sys.path. Add the root so the existing project modules are importable.
REPO_ROOT = Path(__file__).resolve().parents[2]
if str(REPO_ROOT) not in sys.path:
    sys.path.insert(0, str(REPO_ROOT))

# The existing checkers keep fixed subdirectories under CHECKER_TMP_DIR.
# Give this run its own root so concurrent checker processes cannot collide.
_checker_tmp = None
if not os.environ.get("CHECKER_TMP_DIR"):
    _checker_tmp = tempfile.TemporaryDirectory(prefix="fun2spec-checker-")
    os.environ["CHECKER_TMP_DIR"] = _checker_tmp.name

from checkers import compilechecker, fuzzchecker
from codehelper.javahelper import javahelper
from llm import load_model, modelpaths, run_model
from utils.problemreader import read_problem
from utils.sourcepaths import source_directory
from utils.onedown import closing_paren, get_funcs


DELIMITER = "-" * 20
IMPLEMENTATION_VERSION = 2


FUN2SPEC_PROMPT = r'''Generate one Java postcondition for the TARGET REQUIREMENT below, using the method and public API as context. This is an adaptation of Fun2Spec's generate, translate, compile, test, and refine workflow to NL assertion tasks.

TARGET REQUIREMENT (the // @@@ annotation):
{requirement}

Rules:
1. Return only POST(predicate). Express exactly this requirement, not a complete specification of the method. Do not add unrelated size, ordering, return-value, or frame conditions.
2. Use public observers and fields only. Qualify receiver calls explicitly: this.size(), this.contains(x), etc. No private implementation state or invented helpers. Do not mutate state in a predicate.
3. {result_instruction} Use \old(expression) only for pre-call values. Never put \result inside \old: the return value does not exist before the call. Do not use \old(this) as a snapshot of a mutable object.
4. Use &&, ||, ! and comparisons. Write implication as (!(condition) || (consequence)), or fully parenthesize each (condition => consequence). Avoid ternary expressions and chained equalities.
5. Quantifiers, only when the requirement needs them: (\forall int i; 0 <= i && i < upperBound; predicate). Only bounded int quantifiers are supported; Object/E quantifiers, \exists and \sum are unsupported. Prefer a public observer over a quantifier when equivalent.
6. A nontrivial requirement needs a nontrivial predicate. POST(true) and other constant truths are not acceptable substitutes. If validation fails, repair the syntax or expression without weakening the target requirement.
7. Source code can contain bugs. The target NL states the intended condition. A failed test is evidence to investigate, not permission to replace the requirement with what buggy code happens to do.
8. Examples of syntax only (not answers to this task): "empty afterwards" -> POST(this.isEmpty()); "size increased by one" -> POST(this.size() == \old(this.size()) + 1). Return one POST, no explanation.

Java context (other method bodies may be omitted; their declarations are API context):
```java
{code}
```'''


def build_fun2spec_prompt(code):
    """Use the paper's Appendix A instruction template, adapted to Java syntax."""
    code = move_target_method_to_end(code)
    lines = code.splitlines()
    marker = [i for i, line in enumerate(lines)
              if "@@@" in line and line.strip().startswith("//")]
    if len(marker) != 1:
        raise ValueError("Expected exactly one // @@@ annotation in dispatched input")
    # The following line is the ground-truth assertion; keep it out of the prompt.
    target = lines[:marker[0] + 1] + lines[marker[0] + 2:]
    target_method = target_method_info(code)
    if target_method["is_constructor"]:
        result_instruction = (
            "This target is a constructor, so it has no \\result. Describe the constructed "
            "object using this."
        )
    elif target_method["return_type"] == "void":
        result_instruction = "This target returns void, so do not use \\result."
    else:
        result_instruction = "Use \\result to refer to the method's return value."
    return [{"role": "user", "content": FUN2SPEC_PROMPT.format(
        code="\n".join(target), result_instruction=result_instruction,
        requirement=lines[marker[0]].split("@@@", 1)[1].strip(),
    )}]


def target_method_info(code):
    """Describe the declaration containing the input's single @@@ marker."""
    lines = code.splitlines()
    marker_lines = [i for i, line in enumerate(lines) if "@@@" in line and line.strip().startswith("//")]
    if len(marker_lines) != 1:
        raise ValueError("Expected exactly one // @@@ annotation in dispatched input")
    starts = [line for line in get_funcs(lines, "java") if line <= marker_lines[0]]
    if not starts:
        raise ValueError("Could not locate a Java method for the // @@@ annotation")
    start = starts[-1]
    class_source = re.sub(r"/\*.*?\*/|//[^\n]*", "", code, flags=re.S)
    class_match = re.search(r"\bpublic\s+class\s+(\w+)\b", class_source)
    if class_match is None:
        raise ValueError("Could not identify Java class name")
    class_name = class_match.group(1)
    declaration = lines[start].strip()
    constructor = re.search(rf"\b{re.escape(class_name)}\s*\(", declaration) is not None
    method_match = re.search(
        r"^(?:(?:public|protected|private|static|final|synchronized|abstract|native|default)\s+)*"
        r"(?:<[^>]+>\s*)?([\w.$<>?\[\],]+)\s+\w+\s*\(", declaration
    )
    return_type = "void" if constructor else (method_match.group(1) if method_match else "")
    return {"is_constructor": constructor, "return_type": return_type, "start": start}


def move_target_method_to_end(code):
    """Put the annotated method last so the existing checker selects it."""
    lines = code.splitlines()
    info = target_method_info(code)
    start = info["start"]
    marker_line = next(i for i, line in enumerate(lines) if "@@@" in line and line.strip().startswith("//"))
    opening = next((i for i in range(start, marker_line + 1) if "{" in lines[i]), None)
    if opening is None:
        return code
    end = closing_paren(lines, opening)
    if end <= opening or end > len(lines):
        return code

    block_start = start
    while block_start > 0:
        previous = lines[block_start - 1].strip()
        if not previous or previous.startswith(("//", "/*", "*", "*/", "@")):
            block_start -= 1
        else:
            break
    block = lines[block_start:end]
    remaining = lines[:block_start] + lines[end:]
    class_close = next((i for i in range(len(remaining) - 1, -1, -1)
                        if remaining[i].strip() == "}"), None)
    if class_close is None:
        return code
    return "\n".join(remaining[:class_close] + block + remaining[class_close:])


def extract_fun2spec_postcondition(response):
    """Unwrap Fun2Spec's POST(...) response and convert it to checker input."""
    text = response.strip()
    fenced = re.search(r"```(?:\w+)?\s*(.*?)\s*```", text, re.DOTALL)
    if fenced:
        text = fenced.group(1).strip()

    match = re.search(r"\bPOST\s*\(", text)
    if match:
        start = match.end()
        depth = 1
        quote = None
        escaped = False
        for index in range(start, len(text)):
            char = text[index]
            if quote:
                if escaped:
                    escaped = False
                elif char == "\\":
                    escaped = True
                elif char == quote:
                    quote = None
                continue
            if char in ('"', "'"):
                quote = char
                continue
            if text[index] == "(":
                depth += 1
            elif text[index] == ")":
                depth -= 1
                if depth == 0:
                    formula = text[start:index].strip()
                    return f"assert {formula};" if formula else ""
        return ""

    # Accept a bare Java assertion as a recovery path; the prompt still asks
    # for the original POST(...) wrapper.
    assertion = re.search(r"\bassert\s+(.+?);?\s*$", text, re.DOTALL)
    if assertion:
        formula = assertion.group(1).strip().removesuffix(";").strip()
        return f"assert {formula};" if formula else ""
    return ""


def normalize_assertion(code, assertion):
    """Qualify known receiver methods and flatten layout without changing literals."""
    helper = javahelper(code)
    methods = {f["funcname"] for f in helper.funcs if not f["iscstr"]}
    tokens = re.findall(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|[A-Za-z_$][\w$]*|\s+|.', assertion)
    for i, token in enumerate(tokens):
        if token not in methods:
            continue
        prev = next((t for t in reversed(tokens[:i]) if not t.isspace()), "")
        following = next((t for t in tokens[i + 1:] if not t.isspace()), "")
        if following == "(" and prev not in (".", "new", "::", ":"):
            tokens[i] = "this." + token
    return "".join(" " if token.isspace() else token for token in tokens).strip()


def is_trivial(assertion):
    formula = assertion.removeprefix("assert").strip().removesuffix(";")
    return re.sub(r"[\s()]", "", formula) in {"true", "!false", "1==1", "0==0"}


def generate_with_retry(mkey, model, tokenizer, devices, prompt, temp, max_tokens,
                        retries=3):
    """Transport failures do not consume a specification refinement attempt."""
    for retry in range(retries + 1):
        try:
            return run_model(mkey, model, tokenizer, devices, prompt, temp,
                             max_tokens=max_tokens)
        except Exception as exc:
            status = getattr(exc, "status_code", None)
            transient = status in {408, 409, 429} or (status is not None and status >= 500)
            transient |= any(word in type(exc).__name__ for word in ("Timeout", "Connection"))
            if not transient or retry == retries:
                raise
            time.sleep(min(2 ** retry, 8))


def add_feedback(prompt, attempt, assertion, stage):
    message = (
        "\n\nAutomated Fun2Spec-style validation feedback for your previous candidate:\n"
        f"Attempt: {attempt}\n"
        f"Previous assertion: {assertion or '[no assertion extracted]'}\n"
        f"Failed stage and compiler/parser details: {stage}\n"
        "Revise the postcondition so it matches only the TARGET REQUIREMENT and is valid "
        "in the Java assertion syntax specified above. Return only POST(predicate)."
    )
    prompt[-1]["content"] += message
    return prompt


def validate_candidate(code, assertion, filename, datasets, fallback, time_limit):
    code = move_target_method_to_end(code)
    langid = "java"
    prefix, suffix, ground_truth = read_problem(code, langid)
    combinedcodes = source_directory(filename, datasets, fallback)

    if is_trivial(assertion):
        return "trivial candidate: express the target requirement instead of a constant truth"
    try:
        helper = javahelper(prefix + "\n" + suffix)
        helper.trans_formula(helper.extract_formula(assertion))
    except (AssertionError, ValueError, IndexError) as exc:
        return f"parse/translation: {type(exc).__name__}: {exc}"
    compile_diagnostics = []
    original_run = compilechecker.subprocess.run

    def capture_javac(*args, **kwargs):
        command = args[0] if args else kwargs.get("args")
        if isinstance(command, (list, tuple)) and command and command[0] == "javac":
            kwargs["stdout"] = compilechecker.subprocess.PIPE
            kwargs["stderr"] = compilechecker.subprocess.PIPE
            kwargs["text"] = True
            kwargs.setdefault("timeout", time_limit + 90)
            result = original_run(*args, **kwargs)
            diagnostic = (result.stderr or result.stdout or "").strip()
            if diagnostic:
                compile_diagnostics.append(diagnostic)
            return SimpleNamespace(returncode=result.returncode)
        return original_run(*args, **kwargs)

    compilechecker.subprocess.run = capture_javac
    try:
        compiled = compilechecker.cmplecheck(
            langid, prefix, suffix, ground_truth, assertion, combinedcodes
        )
    finally:
        compilechecker.subprocess.run = original_run
    if not compiled:
        details = compile_diagnostics[0] if compile_diagnostics else "no javac diagnostics captured"
        return f"compilation: {details[:2000]}"
    # Capture javac/factory/Randoop diagnostics as well as Python checker output.
    diagnostics = []
    original_run = fuzzchecker.subprocess.run

    def capture_tests(*args, **kwargs):
        kwargs.update(stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        kwargs.setdefault("timeout", time_limit + 90)
        result = original_run(*args, **kwargs)
        if result.returncode:
            diagnostics.append((result.stderr or result.stdout or "")[-3000:])
        return result

    output = io.StringIO()
    fuzzchecker.subprocess.run = capture_tests
    try:
        with redirect_stdout(output), redirect_stderr(output):
            tested = fuzzchecker.fuzzcheck(
                langid, prefix, suffix, ground_truth, assertion, combinedcodes,
                "soundness", time_limit=time_limit,
            )
    finally:
        fuzzchecker.subprocess.run = original_run
    if not tested:
        details = "\n".join(diagnostics) or output.getvalue()[-3000:]
        if not diagnostics:
            error_tests = sorted(Path(fuzzchecker.tmp_dir).glob("**/ErrorTest[0-9]*.java"))
            if error_tests:
                test_source = error_tests[0].read_text()
                test_start = test_source.find("@Test")
                details += "\nGenerated failing test:\n" + test_source[max(0, test_start):][:3000]
        return ("Randoop test validation: " + (details or
                "Candidate failed generated tests. No counterexample was exposed by the checker.")
                + " Keep the target NL condition; the implementation may be buggy.")
    return None


def atomic_write_text(path, text):
    """Replace one checkpoint file atomically so a killed run keeps its prior data."""
    temporary = path.with_name(path.name + ".tmp")
    temporary.write_text(text, encoding="utf-8")
    os.replace(temporary, path)


def split_saved_candidates(path):
    if not path.is_file():
        return []
    return [part.strip() for part in path.read_text(encoding="utf-8").split(DELIMITER)
            if part.strip()]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--codedir", type=Path, required=True,
                        help="Dispatched Java inputs containing one // @@@ assertion per file.")
    parser.add_argument("--datasets", type=Path, default=Path("datasets"))
    parser.add_argument("--combinedcodesdir", type=Path, default=None)
    parser.add_argument("--resultdir", type=Path, default=Path("results/fun2spec-v2"))
    parser.add_argument("--modellist", nargs="+", required=True, choices=sorted(modelpaths))
    parser.add_argument("--codelist", nargs="+", default=[])
    parser.add_argument("--temp", type=float, default=0.0)
    parser.add_argument("--max-retries", type=int, default=5,
                        help="Number of refinements after the initial candidate.")
    parser.add_argument("--time-limit", type=int, default=30)
    parser.add_argument("--max-tokens", type=int, default=4096)
    parser.add_argument("--api-retries", type=int, default=3)
    parser.add_argument("--keep-compile-fallback", action="store_true",
                        help="After exhausting retries, keep the first compiled candidate if tests all fail. Mark it compile-only, never test-valid (useful for buggy implementations).")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--resume", action="store_true",
                        help="Continue incomplete inputs from their saved attempt (requires --write).")
    args = parser.parse_args()

    if args.max_tokens < 1 or args.api_retries < 0 or args.time_limit < 1:
        parser.error("max-tokens/time-limit must be positive; api-retries nonnegative")
    if args.max_retries < 0:
        parser.error("--max-retries must be nonnegative")
    if not args.write:
        parser.error("Use --write to save raw candidates and validation summaries")
    if args.resume and not args.write:
        parser.error("--resume requires --write")

    args.resultdir.mkdir(parents=True, exist_ok=True)
    fallback = args.combinedcodesdir or args.datasets

    for mkey in args.modellist:
        model_path = modelpaths[mkey]
        model_name = model_path.split("/")[-1]
        output_dir = args.resultdir / model_name / f"fun2spec-{args.temp}"
        output_dir.mkdir(parents=True, exist_ok=True)
        tokenizer, model, devices = load_model(mkey)

        for filename in sorted(os.listdir(args.codedir)):
            input_path = args.codedir / filename
            if not input_path.is_file() or filename.endswith((".extract", ".logprob")):
                continue
            if args.codelist and filename.split(".")[-1] not in args.codelist:
                continue

            code = input_path.read_text(encoding="utf-8")
            if not re.search(r"(?m)^\s*//\s*@@@", code):
                continue  # dispatch helper inputs are not assertion tasks
            raw_path = output_dir / filename
            extract_path = output_dir / f"{filename}.extract"
            summary_path = output_dir / f"{filename}.fun2spec.json"
            raw_candidates = []
            assertions = []
            attempts = []
            feedback_stage = None
            feedback_assertion = None

            if args.resume and summary_path.is_file():
                try:
                    previous = json.loads(summary_path.read_text(encoding="utf-8"))
                    if previous.get("implementation_version") != IMPLEMENTATION_VERSION:
                        raise RuntimeError("checkpoint belongs to a different implementation; use a new result directory")
                    previous_attempts = previous.get("attempts", [])
                    is_complete = (
                        previous.get("selected_attempt") is not None
                        or len(previous_attempts) >= args.max_retries + 1
                    )
                    if is_complete:
                        print(f"{filename}: resume skipped (already complete)")
                        continue

                    attempts = previous_attempts
                    raw_candidates = [a.get("raw_response", "") for a in attempts]
                    while len(raw_candidates) < len(attempts):
                        raw_candidates.append("[previous raw response unavailable]")
                    assertions = [item.get("assertion", "") for item in attempts]
                    if attempts:
                        feedback_stage = attempts[-1].get("failure_stage")
                        feedback_assertion = attempts[-1].get("assertion", "")
                    print(f"{filename}: resuming at attempt {len(attempts)}")
                except (OSError, ValueError, TypeError) as exc:
                    print(f"{filename}: could not read checkpoint ({exc}); restarting")

            def save_outputs():
                selected = next((a for a in attempts if a["test_valid"]), None)
                exhausted = len(attempts) >= args.max_retries + 1
                if selected is None and exhausted and args.keep_compile_fallback:
                    selected = next((a for a in attempts if a.get("compile_valid")), None)
                selection_status = ("test-valid" if selected["test_valid"] else "compile-only") if selected else "no-candidate"
                atomic_write_text(raw_path,
                    ("\n" + DELIMITER + "\n").join(raw_candidates) + "\n" + DELIMITER + "\n",
                )
                atomic_write_text(extract_path,
                    ("\n" + DELIMITER + "\n").join(assertions) + "\n" + DELIMITER + "\n",
                )
                atomic_write_text(summary_path,
                    json.dumps({
                        "implementation_version": IMPLEMENTATION_VERSION,
                        "input": str(input_path),
                        "model": mkey,
                        "config": {"temp": args.temp, "max_tokens": args.max_tokens,
                                   "time_limit": args.time_limit, "max_retries": args.max_retries,
                                   "keep_compile_fallback": args.keep_compile_fallback},
                        "attempts": attempts,
                        "selected_attempt": selected["attempt"] if selected else None,
                        "selection_status": selection_status,
                        "skipped": any(item.get("skipped", False) for item in attempts),
                    }, ensure_ascii=False, indent=2) + "\n",
                )

            for attempt in range(len(attempts), args.max_retries + 1):
                try:
                    prompt = build_fun2spec_prompt(code)
                    if feedback_stage is not None:
                        prompt = add_feedback(prompt, attempt, feedback_assertion, feedback_stage)
                    response = generate_with_retry(
                        mkey, model, tokenizer, devices, prompt, args.temp,
                        args.max_tokens, args.api_retries,
                    )
                    assertion = extract_fun2spec_postcondition(response)
                    if assertion:
                        assertion = normalize_assertion(move_target_method_to_end(code), assertion)
                except Exception as exc:
                    error = f"{type(exc).__name__}: {exc}"
                    save_outputs()
                    checkpoint = json.loads(summary_path.read_text())
                    checkpoint["generation_error"] = error
                    atomic_write_text(summary_path, json.dumps(checkpoint, indent=2) + "\n")
                    print(f"{filename}: generation interrupted: {error}; --resume will retry")
                    break

                raw_candidates.append(response)
                assertions.append(assertion)

                if not assertion:
                    failure_stage = "invalid formatting: return one complete POST(predicate) with balanced parentheses"
                else:
                    try:
                        failure_stage = validate_candidate(
                            code, assertion, filename, args.datasets, fallback, args.time_limit
                        )
                    except Exception as exc:
                        error = f"{type(exc).__name__}: {exc}"
                        failure_stage = f"checker error: {error}"

                attempts.append({
                    "attempt": attempt,
                    "assertion": assertion,
                    "raw_response": response,
                    "compile_valid": failure_stage is None or failure_stage.startswith("Randoop test validation:"),
                    "failure_stage": failure_stage,
                    "test_valid": failure_stage is None,
                })
                feedback_stage = failure_stage
                feedback_assertion = assertion

                save_outputs()
                if failure_stage is None:
                    break
                print(f"{filename}: attempt {attempt} failed {failure_stage}")

        del model
        del tokenizer


if __name__ == "__main__":
    main()
