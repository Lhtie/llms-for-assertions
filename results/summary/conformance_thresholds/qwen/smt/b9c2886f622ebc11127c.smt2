; A: assert this.get(this.size() - 1).equals(e);
; B: assert \result && this.lastElement().equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_e41e019c902dac34263c ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2395 (s_3f9d4b916efcf28b397a (s_e41e019c902dac34263c s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x1304 (and s_c77e345f5816a540dc5c $x2395)))
 (let ((?x623 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x480 (s_3f9d4b916efcf28b397a ?x623 s_0e232f9a67dcc3a77005)))
 (xor $x480 $x1304))))))
(check-sat)
