; A: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; i >= fromIndex && i < toIndex; this.get(i) == !\old(this.get(i)));
; B: assert (\old(fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex)) => (\forall int i; i >= fromIndex && i < toIndex; this.get(i) == !\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x552 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x166 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1232 (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x1232 (= $x166 (not (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))))))
 ))
 (let (($x1238 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x295 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x2808 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x2238 (=> (and (and $x2808 $x295) $x1238) $x552)))
 (xor $x2238 $x2238)))))))
(check-sat)
