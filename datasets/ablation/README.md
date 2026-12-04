# Ablation dataset

All four sample groups use a unified `mut_xxx` directory layout (`mut_000` through `mut_033`). Each directory groups files from one sampled source version; the C2S sample is one directory containing its selected classes. `manifest.csv` records the source group, original source path and mutation ID, selected assertion, and new output path.

Each source group contributes at most 20 selected NL assertion/spec pairs. Java files are included only when they contain a selected assertion; surrounding implementation is retained and unselected `// @@@` assertion pairs are removed.


## Target implementation ablation

`no_target_implementation` now defaults to a fixed 40-task subset of the original
80-task pool: 10 tasks per source group. The parent dataset is unchanged.
[`no_target_implementation_40.csv`](no_target_implementation_40.csv) lists every
selected task with `coverage_tags` and `selection_rationale`. Selection uses task
structure/semantics, not model scores, correctness labels or generated results.

C2S covers 10 structures, including constructor, array-return, indexed frame,
bit-range, size-change, Boolean-return, clone identity, stack and graph cases.
Buggy Code and Buggy Assertion each cover 10 structures, with old-state returns,
quantified updates, reset/count relations, and varied deliberately incorrect
arithmetic, positions, polarity and ordering in Buggy Assertion. Naturalness
covers UnionFind, Trie and TreeSet, with insertion/removal, guarded returns,
empty/null cases, prefix quantification, extrema and structural counts.

This is a deliberately diverse small suite, not a random sample or a claim of
statistical representativeness of the full datasets.
Only the generation prompt changes: the target method retains its signature,
documentation and `// @@@` NL, while its body is replaced by the NL comment alone.
Observer declarations, instructions and few-shot examples are unchanged. Original
implementations and GT remain available to the existing checker; conformance
roundtrip/NLI, validity, equivalence and active selection are unchanged.

Run from the repository root in the usual model environment:

```bash
# Prepare the 40 selected inputs and paired prompt previews, without calling a model.
bash scripts/run_no_target_implementation_ablation.sh --prepare-only

# GPT-OSS-120B via Together; 5 candidates, temperature 0.6, conf threshold 0.6.
bash scripts/run_no_target_implementation_ablation.sh --model gpt-oss-api

# Local GPT-OSS-120B, using the project's normal local model configuration.
bash scripts/run_no_target_implementation_ablation.sh --model gpt-oss
```

Outputs are isolated under `results/ablation/no_target_implementation_40/`:

- `inputs/`: unmodified dispatched inputs used by the checker.
- `generations/<model>/default-0.6-True-no-target-implementation/`: fresh candidates.
- `<model>/generation_prompt_example.json`: exact ablated prompt preview.
- `<model>/generation_prompt_with_implementation.json`: corresponding baseline prompt.
- `<model>/experiment.json`: source counts, input hashes and run configuration.
- `<model>/checks/conf_active.txt`: full pipeline report including final selections
  and GT equivalence results.

`selection.csv` in the output root records the exact selected manifest. Input
filenames and global task IDs match the original ablation inputs, enabling paired
comparison. The previous 80-task no-target-implementation experiment directory
has been removed; this setting defaults to the fixed 40-task selection.

The runner resumes complete generations/checker entries, and never reuses baseline
candidates or conformance scores. `--limit N` supports a small run before the full
40-task experiment. Use a new `--output-root` when changing experimental parameters.
The generation-only flag is also available directly as
`python3 main.py ... --omit-target-implementation`; it adds a separate output suffix
so baseline generation files cannot be mistaken for ablated generations.

Local transformation tests: `python3 -m unittest utils.test_prompt_ablation -v`.
