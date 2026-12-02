; A: assert fromIndex <= toIndex && \forall int i; fromIndex <= i && i < toIndex; this.get(i);
; B: assert fromIndex < toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1147 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x70 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x43 (and $x70 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x43 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true)))))
 ))
 (let (($x33 (=> (bvslt s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329) $x1147)))
 (let (($x93 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x762 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x70 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x43 (and $x70 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x43 $x762)))))
 ))
 (let (($x1242 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x980 (and $x1242 $x93)))
 (xor $x980 $x33)))))))
(check-sat)
