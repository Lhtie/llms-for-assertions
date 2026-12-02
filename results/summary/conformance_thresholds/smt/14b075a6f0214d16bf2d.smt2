; A: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => \forall int i; i >= fromIndex && i < toIndex; this.get(i) == value;
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; i >= fromIndex && i < toIndex; this.get(i) == value);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_12bb34a7bad84e30b883 () Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x3056 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2823 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) s_12bb34a7bad84e30b883)))
 (let (($x2372 (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x2372 $x2823))))
 ))
 (let (($x2634 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x3451 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x2371 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x2160 (=> (and (and $x2371 $x3451) $x2634) $x3056)))
 (xor $x2160 $x2160)))))))
(check-sat)
