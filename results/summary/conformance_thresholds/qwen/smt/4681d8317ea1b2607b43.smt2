; A: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) == true;
; B: assert fromIndex <= toIndex && \forall int i; fromIndex <= i && i < toIndex; this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x2145 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1708 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x375 (and $x1155 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x375 $x1708)))))
 ))
 (let (($x1388 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x1844 (and $x1388 $x2145)))
 (let (($x2407 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x375 (and $x1155 (bvslt bound_i_0 s_e2c909dc607494a1c329))))
 (=> $x375 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true)))))
 ))
 (let (($x366 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x920 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1419 (=> (and (and $x920 $x366) $x1388) $x2407)))
 (xor $x1419 $x1844)))))))))
(check-sat)
