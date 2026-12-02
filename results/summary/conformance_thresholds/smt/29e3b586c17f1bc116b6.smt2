; A: assert \forall int i; 0 <= i && (i < fromIndex || i >= toIndex); this.get(i) == \old(this.get(i));
; B: assert \forall int i; (i < fromIndex || i >= toIndex); this.get(i) == \old(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1714 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2238 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1238 (or (bvslt bound_i_0 s_6e9d54ee11ad82903332) (bvsge bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x1238 $x2238))))
 ))
 (let (($x1782 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2238 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1238 (or (bvslt bound_i_0 s_6e9d54ee11ad82903332) (bvsge bound_i_0 s_e2c909dc607494a1c329))))
 (let (($x1159 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1159 $x1238) $x2238)))))
 ))
 (xor $x1782 $x1714))))
(check-sat)
