Qwen default GT-replay audit

Only the 91 fixed pairs with missing replay observations were rerun.
Original pipeline: independent mode, two rounds, 30 seconds per direction; 8 concurrent workers.
52 historically GT-positive and 2 historically GT-negative observations are retained.
Fresh reruns: 2 generated distinguishing tests and completed GT replay; both had conflicting directions and final decision unknown.
88 completed their searches without a distinguishing test.
1 pair (C2S LinkedList49) failed witness compilation because an assertion ends with a stray backslash; it did not search or replay GT.
Observed GT coverage over 145 pairs is now 54. This fills missing observations using fresh reruns; it does not recover historical execution traces.
All fresh final decisions remain unknown, so existing tournament winners and Acc/Prec/Rec are unchanged.
Per-pair JSON files record stages and seeds; corresponding .log files contain original active output.
summary.json gives dataset totals; runtime.json records Java/Python versions and active.py/Randoop hashes.
