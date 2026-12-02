; A: assert \forall int i; 0 <= i && i < this.length(); this.get(i) == (\old(this.get(i)) && !set.get(i));
; B: assert \forall int i; 0 <= i && i < this.length(); this.get(i) == (\old(this.get(i)) && !set.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_149d6d29f9efd87ba479 () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x691 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x152 (and (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0) (not (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))))
 (let (($x1746 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) $x152)))
 (let (($x1686 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1686 (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_d82aaea33246aeac60c6))) $x1746)))))
 ))
 (xor $x691 $x691)))
(check-sat)
