; A: assert \forall int i; fromIndex <= i && i < toIndex; this.get(i) == false;
; B: assert \forall int i; fromIndex <= i && i < toIndex; !this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x74 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x3126 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x585 (not $x3126)))
 (let (($x2650 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x1096 (and $x2650 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x1096 $x585))))))
 ))
 (let (($x407 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2650 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x1096 (and $x2650 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x1096 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) false)))))
 ))
 (xor $x407 $x74))))
(check-sat)
