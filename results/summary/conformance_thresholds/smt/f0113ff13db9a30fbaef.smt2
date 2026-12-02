; A: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; i >= fromIndex && i < toIndex; this.get(i));
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; i >= fromIndex && i < toIndex; this.get(i) == true);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x661 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x598 (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x598 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true))))
 ))
 (let (($x892 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x839 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x1471 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1011 (and (and $x1471 $x839) $x892)))
 (let (($x276 (=> $x1011 $x661)))
 (let (($x1239 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2867 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x598 (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x598 $x2867))))
 ))
 (let (($x238 (=> $x1011 $x1239)))
 (xor $x238 $x276))))))))))
(check-sat)
