; A: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; i < fromIndex || i >= toIndex; this.get(i) == \old(this.get(i)));
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => \forall int i; i >= 0 && (i < fromIndex || i >= toIndex); this.get(i) == \old(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x817 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2305 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x2898 (or (bvslt bound_i_0 s_6e9d54ee11ad82903332) (bvsge bound_i_0 s_e2c909dc607494a1c329))))
 (let (($x2800 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x2800 $x2898) $x2305)))))
 ))
 (let (($x892 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x839 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x1471 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1011 (and (and $x1471 $x839) $x892)))
 (let (($x978 (=> $x1011 $x817)))
 (let (($x2144 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2305 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x2898 (or (bvslt bound_i_0 s_6e9d54ee11ad82903332) (bvsge bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x2898 $x2305))))
 ))
 (let (($x2440 (=> $x1011 $x2144)))
 (xor $x2440 $x978))))))))))
(check-sat)
