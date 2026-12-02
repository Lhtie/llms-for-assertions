; A: assert (fromIndex >= 0) => (\forall int i; fromIndex <= i && i < \result; this.get(i));
; B: assert (fromIndex >= 0) => \forall int i; i >= fromIndex && i < \result; this.get(i) == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x2372 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1440 (bvslt bound_i_0 s_c77e345f5816a540dc5c)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x1440) (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true))))
 ))
 (let (($x230 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x149 (=> $x230 $x2372)))
 (let (($x2111 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2823 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1440 (bvslt bound_i_0 s_c77e345f5816a540dc5c)))
 (let (($x1583 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1583 $x1440) $x2823)))))
 ))
 (let (($x3136 (=> $x230 $x2111)))
 (xor $x3136 $x149)))))))
(check-sat)
