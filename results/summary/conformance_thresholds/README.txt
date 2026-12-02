GPT-OSS no-conformance and threshold analysis (saved results only)

Accuracy/precision/recall reuse existing equiv_res labels, which are finite-test
labels, not SMT-proven equivalence to GT. Recall's denominator is any True in
equiv_res, regardless of candidate validity/conformance. No result is rewritten.

0.6 uses the latest saved run in active_conformance_threshold_0p6 and its
per-pair runtime log. No reconstruction sidecar is present for this run.
No-conformance reads active_no_conformance and uses saved logprob ranking/fallback.
Other settings use the corresponding threshold directory. Candidate-check arrays
are checked against the original default report. Byes are excluded from counts.
Reconstruction provenance is in the report's .reconstruction.json sidecar; GT
counts can remain lower bounds when the reused observations lacked runtime logs.

SMT queries check XOR(A,B), independent of method bodies and transitions.
Both formulas share each parameter, return value, and method/field UF; old and
new observations are separate, with the same state convention on both sides.
Signed int arithmetic uses 32-bit bitvectors; unsupported syntax is explicit.
Java calls, including equals, are uninterpreted observations: container laws,
null exceptions, object identity/value relationships, heap constraints and
full Java execution semantics are NOT encoded. SAT is therefore an ABSTRACT
counterexample, NOT a confirmed Java semantic difference. UNSAT is equivalence
in this model, not a claim that the project's Java lowering agrees with it.
Unsupported and solver unknown remain unresolved and are not counted equivalent.

GT pairs counts unique tournament comparisons with a logged completed GT
replay in any direction or round. Multiple replays in a pair count once; this
is not a count of individual Java tests. gt_test_available_pairs also counts
targeted replay-test compile/run failures. Runs without detailed logs provide
only a lower bound from conclusive active decisions, since conflicting GT
decisions can end as unknown. No witness/test count is inferred from SMT SAT.

Some logically equivalent formulas nevertheless have GT-replay logs (see
smt_gt_disagreements.json); this is evidence of a formula/Java-lowering or test
semantics discrepancy, not proof that a GT replay establishes non-equivalence.
The BitSet example's formulas are propositional equivalents at every index.

Artifacts: rows.json/summary.csv have exact denominators; pair_audit.json contains
each comparison and formulas, SMT verdict/model/symbol mapping and GT evidence;
smt/ contains reproducible SMT-LIB queries; sources.json records report hashes.
