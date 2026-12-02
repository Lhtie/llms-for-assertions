; A: assert (fromIndex >= 0 && toIndex >= fromIndex) => (\forall int i; i >= fromIndex && i < toIndex; this.get(i) == !\old(this.get(i)));
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; i >= fromIndex && i < toIndex; this.get(i) == !\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x2808 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x3315 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1127 (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x1127 (= $x3315 (not (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))))))
 ))
 (let (($x2574 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x2138 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x195 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x151 (=> (and (and $x195 $x2138) $x2574) $x2808)))
 (let (($x122 (=> (and $x195 (bvsge s_e2c909dc607494a1c329 s_6e9d54ee11ad82903332)) $x2808)))
 (xor $x122 $x151))))))))
(check-sat)
