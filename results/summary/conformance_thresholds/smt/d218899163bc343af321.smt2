; A: assert this.get(0).equals(e);
; B: assert this.size() > 0 && this.get(0).equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1973 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (_ bv0 32)) s_0e232f9a67dcc3a77005)))
 (let (($x3646 (and (bvslt (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)) $x1973)))
 (xor $x1973 $x3646))))
(check-sat)
