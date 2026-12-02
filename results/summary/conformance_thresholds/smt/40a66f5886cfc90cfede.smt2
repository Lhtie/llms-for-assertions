; A: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; fromIndex <= i && i < toIndex; this.get(i) == value);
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
 (let (($x188 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1202 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) s_12bb34a7bad84e30b883)))
 (let (($x367 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x367) $x1202))))
 ))
 (let (($x892 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x839 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x1471 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1011 (and (and $x1471 $x839) $x892)))
 (let (($x2144 (=> $x1011 $x188)))
 (let (($x2838 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1202 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) s_12bb34a7bad84e30b883)))
 (let (($x367 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (let (($x2885 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x2885 $x367) $x1202)))))
 ))
 (let (($x80 (=> $x1011 $x2838)))
 (xor $x80 $x2144))))))))))
(check-sat)
