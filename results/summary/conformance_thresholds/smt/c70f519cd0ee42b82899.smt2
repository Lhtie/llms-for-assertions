; A: assert \forall int i; \result < i && i <= fromIndex; this.get(i) == true;
; B: assert \forall int i; \result < i && i <= fromIndex; this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x2253 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1222 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x37 (bvsle bound_i_0 s_6e9d54ee11ad82903332)))
 (let (($x1793 (and (bvslt s_c77e345f5816a540dc5c bound_i_0) $x37)))
 (=> $x1793 $x1222)))))
 ))
 (let (($x185 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x37 (bvsle bound_i_0 s_6e9d54ee11ad82903332)))
 (let (($x1793 (and (bvslt s_c77e345f5816a540dc5c bound_i_0) $x37)))
 (=> $x1793 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true)))))
 ))
 (xor $x185 $x2253))))
(check-sat)
