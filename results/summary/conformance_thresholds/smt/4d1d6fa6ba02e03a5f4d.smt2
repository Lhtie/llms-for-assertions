; A: assert \forall int i; 0 <= i; this.get(i) == (\old(this.get(i)) && set.get(i));
; B: assert \forall int i; i>=0; this.get(i) == (\old(this.get(i)) && set.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_149d6d29f9efd87ba479 () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1806 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x5 (and (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0) (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0))))
 (let (($x633 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) $x5)))
 (let (($x1246 (bvsle (_ bv0 32) bound_i_0)))
 (=> $x1246 $x633)))))
 ))
 (xor $x1806 $x1806)))
(check-sat)
