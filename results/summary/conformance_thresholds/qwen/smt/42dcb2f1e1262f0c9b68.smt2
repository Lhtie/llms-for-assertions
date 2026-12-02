; A: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) != \old(this.get(i)) ;
; B: assert fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex => \forall int i; fromIndex <= i && i < toIndex; this.get(i) != \old(this.get(i)) ;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1528 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2015 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1105 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x947 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x947 (bvslt bound_i_0 s_e2c909dc607494a1c329)) (and (distinct $x1105 $x2015) true))))))
 ))
 (let (($x888 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x741 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x2467 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1340 (=> (and (and $x2467 $x741) $x888) $x1528)))
 (xor $x1340 $x1340)))))))
(check-sat)
