; A: assert fromIndex < toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) == true;
; B: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x2407 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1155 (bvslt bound_i_0 s_e2c909dc607494a1c329)) (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true))))
 ))
 (let (($x1388 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x2089 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x95 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1404 (=> (and (and $x95 $x2089) $x1388) $x2407)))
 (let (($x141 (=> (bvslt s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329) $x2407)))
 (xor $x141 $x1404))))))))
(check-sat)
