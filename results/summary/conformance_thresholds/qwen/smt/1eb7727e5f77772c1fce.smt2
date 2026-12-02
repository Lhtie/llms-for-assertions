; A: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) == !\old(this.get(i)) ;
; B: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) == !\old(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x232 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2159 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x899 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x899 (bvslt bound_i_0 s_e2c909dc607494a1c329)) (= $x2159 (not (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))))))
 ))
 (let (($x2441 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x489 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x533 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1956 (=> (and (and $x533 $x489) $x2441) $x232)))
 (xor $x1956 $x1956)))))))
(check-sat)
