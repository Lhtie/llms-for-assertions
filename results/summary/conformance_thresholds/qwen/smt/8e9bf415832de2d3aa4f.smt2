; A: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) != \old(this.get(i)) ;
; B: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) != \old(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x135 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2295 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1708 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1155 (bvslt bound_i_0 s_e2c909dc607494a1c329)) (and (distinct $x1708 $x2295) true))))))
 ))
 (let (($x295 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x914 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x299 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x2390 (=> (and (and $x299 $x914) $x295) $x135)))
 (xor $x2390 $x2390)))))))
(check-sat)
