; A: assert this.size() > 0 && this.get(this.size() - 1).equals(role);
; B: assert this.get(this.size() - 1).equals(role);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x1110 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1205 (s_3f9d4b916efcf28b397a ?x1110 s_976f8a972b3e6d6f6e0c)))
 (let (($x1380 (and (bvslt (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)) $x1205)))
 (xor $x1380 $x1205)))))
(check-sat)
