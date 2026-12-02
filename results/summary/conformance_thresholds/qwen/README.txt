Qwen default versus no-conformance: saved results only.
All task IDs and candidate-check arrays are checked against the default report.
Default prefers deduplicated reconstructed reports; pair sources are retained in audit sidecars.
Missing replay observations are filled by supplemental fixed-pair reruns when available; this measures fresh search behavior, not the lost historical trace.
No-conformance GT counts use aligned experiment.log traces, including conflicting decisions.
SMT SAT is only a difference in the uninterpreted-observation abstraction; it is not
a concrete Java witness. Unsupported formulas are never counted equivalent.
Both settings now deduplicate assertion text. Cached unknown comparisons remain unknown.
No model or Java test is run. Original reports and GPT-OSS tables are unchanged.
