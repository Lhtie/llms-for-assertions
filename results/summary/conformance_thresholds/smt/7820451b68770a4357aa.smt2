; A: assert (\result != -1) => (!this.get(\result));
; B: assert (\result != -1) => !this.get(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x79 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x2800 (=> (and (distinct s_c77e345f5816a540dc5c (bvneg (_ bv1 32))) true) $x79)))
 (xor $x2800 $x2800))))
(check-sat)
