; A: assert (fromIndex >= 0 && toIndex >= fromIndex) => \forall int i; i >= fromIndex && i < toIndex; this.get(i);
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; fromIndex <= i && i < toIndex; this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1940 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1328 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1986 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (let (($x1973 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1973 $x1986) $x1328)))))
 ))
 (let (($x942 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x1072 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x2650 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x2506 (=> (and (and $x2650 $x1072) $x942) $x1940)))
 (let (($x1076 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1328 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1986 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x1986) $x1328))))
 ))
 (let (($x3496 (=> (and $x2650 (bvsge s_e2c909dc607494a1c329 s_6e9d54ee11ad82903332)) $x1076)))
 (xor $x3496 $x2506)))))))))
(check-sat)
