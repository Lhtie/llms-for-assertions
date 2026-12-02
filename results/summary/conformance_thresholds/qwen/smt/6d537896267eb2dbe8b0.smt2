; A: assert this.contains(e);
; B: assert this.contains(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1105 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (xor $x1105 $x1105)))
(check-sat)
