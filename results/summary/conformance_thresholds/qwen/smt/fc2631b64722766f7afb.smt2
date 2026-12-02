; A: assert this.peekFirst().equals(e);
; B: assert this.peekLast().equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_cb0ff601a1ca57b4a90a ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_4de54e31705338dc2340 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2650 (s_3f9d4b916efcf28b397a (s_cb0ff601a1ca57b4a90a s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x1960 (s_3f9d4b916efcf28b397a (s_4de54e31705338dc2340 s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (xor $x1960 $x2650))))
(check-sat)
