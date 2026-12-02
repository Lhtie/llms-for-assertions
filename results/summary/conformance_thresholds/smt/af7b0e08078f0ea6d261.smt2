; A: assert (\result != -1) => \forall int i; fromIndex <= i && i < \result; !this.get(i);
; B: assert (\result != -1) => (\forall int i; fromIndex <= i && i < \result; !this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1238 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x513 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1776 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1776 (bvslt bound_i_0 s_c77e345f5816a540dc5c)) $x513))))
 ))
 (let (($x2826 (=> (and (distinct s_c77e345f5816a540dc5c (bvneg (_ bv1 32))) true) $x1238)))
 (xor $x2826 $x2826))))
(check-sat)
