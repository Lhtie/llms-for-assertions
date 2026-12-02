; A: assert (fromIndex >= 0 && toIndex >= fromIndex) => \forall int i; fromIndex <= i && i < toIndex; !this.get(i);
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => \forall int i; i >= fromIndex && i < toIndex; !this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x2580 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2236 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x958 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x958) $x2236))))
 ))
 (let (($x3620 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x2016 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x1025 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1326 (=> (and (and $x1025 $x2016) $x3620) $x2580)))
 (let (($x2759 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2236 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x958 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (let (($x711 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x711 $x958) $x2236)))))
 ))
 (let (($x82 (=> (and $x1025 (bvsge s_e2c909dc607494a1c329 s_6e9d54ee11ad82903332)) $x2759)))
 (xor $x82 $x1326)))))))))
(check-sat)
