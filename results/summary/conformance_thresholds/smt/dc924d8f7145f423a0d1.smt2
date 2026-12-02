; A: assert \forall int i; i >= fromIndex && i < toIndex; this.get(i);
; B: assert \forall int i; fromIndex <= i && i < toIndex; this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1096 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x967 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x579 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (let (($x3320 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x3320 $x579) $x967)))))
 ))
 (let (($x585 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x967 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x579 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x579) $x967))))
 ))
 (xor $x585 $x1096))))
(check-sat)
