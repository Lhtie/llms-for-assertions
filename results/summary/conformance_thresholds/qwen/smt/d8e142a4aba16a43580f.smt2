; A: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => \forall int i; 0 <= i && (i < fromIndex || i >= toIndex); this.get(i) == \old(this.get(i));
; B: assert \forall int i; 0 <= i && (i < fromIndex || i >= toIndex); this.get(i) == \old(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x7 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x41 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x935 (or (bvslt bound_i_0 s_6e9d54ee11ad82903332) (bvsge bound_i_0 s_e2c909dc607494a1c329))))
 (let (($x790 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x790 $x935) $x41)))))
 ))
 (let (($x1242 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x518 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x56 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1229 (=> (and (and $x56 $x518) $x1242) $x7)))
 (xor $x1229 $x7)))))))
(check-sat)
