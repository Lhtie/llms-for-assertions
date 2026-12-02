; A: assert this.get(0).equals(e);
; B: assert this.lastElement().equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_e41e019c902dac34263c ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2395 (s_3f9d4b916efcf28b397a (s_e41e019c902dac34263c s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x106 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (_ bv0 32)) s_0e232f9a67dcc3a77005)))
 (xor $x106 $x2395))))
(check-sat)
