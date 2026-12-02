; A: assert (fromIndex >= 0 && toIndex >= fromIndex) => \forall int i; fromIndex <= i && i < toIndex; this.get(i) == value;
; B: assert \forall int i; i >= fromIndex && i < toIndex; this.get(i) == value;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_12bb34a7bad84e30b883 () Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x2634 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x151 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) s_12bb34a7bad84e30b883)))
 (let (($x958 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x958) $x151))))
 ))
 (let (($x891 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x151 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) s_12bb34a7bad84e30b883)))
 (let (($x958 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (let (($x711 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x711 $x958) $x151)))))
 ))
 (let (($x1025 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x2171 (=> (and $x1025 (bvsge s_e2c909dc607494a1c329 s_6e9d54ee11ad82903332)) $x891)))
 (xor $x2171 $x2634))))))
(check-sat)
