; A: assert \forall int i; fromIndex <= i && i < toIndex; this.get(i) == true;
; B: assert \forall int i; fromIndex <= i && i < toIndex; this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x2713 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2179 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1595 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x651 (and $x1595 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x651 $x2179)))))
 ))
 (let (($x2616 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1595 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x651 (and $x1595 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x651 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true)))))
 ))
 (xor $x2616 $x2713))))
(check-sat)
