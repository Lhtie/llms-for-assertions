; A: assert \forall int i; i < fromIndex || i >= toIndex; this.get(i) == \old(this.get(i));
; B: assert \forall int i; i >= 0 && (i < fromIndex || i >= toIndex); this.get(i) == \old(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1776 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x513 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x558 (or (bvslt bound_i_0 s_6e9d54ee11ad82903332) (bvsge bound_i_0 s_e2c909dc607494a1c329))))
 (let (($x741 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x741 $x558) $x513)))))
 ))
 (let (($x1011 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x513 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x558 (or (bvslt bound_i_0 s_6e9d54ee11ad82903332) (bvsge bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x558 $x513))))
 ))
 (xor $x1011 $x1776))))
(check-sat)
