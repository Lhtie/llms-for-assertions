; A: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; !this.get(i);
; B: assert fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; !this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x375 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x829 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1155 (bvslt bound_i_0 s_e2c909dc607494a1c329)) $x829))))
 ))
 (let (($x295 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x366 (=> $x295 $x375)))
 (let (($x914 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x299 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x2562 (=> (and (and $x299 $x914) $x295) $x375)))
 (xor $x2562 $x366))))))))
(check-sat)
