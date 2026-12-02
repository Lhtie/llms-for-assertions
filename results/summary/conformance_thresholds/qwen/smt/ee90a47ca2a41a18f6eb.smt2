; A: assert \forall int i; 0 <= i && i < this.length(); this.get(i) == (\old(this.get(i)) || set.get(i));
; B: assert \forall int i; 0 <= i && i < this.size(); this.get(i) == (\old(this.get(i)) || set.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_149d6d29f9efd87ba479 () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1162 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x732 (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))
 (let (($x938 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1909 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x39 (= $x1909 (or $x938 $x732))))
 (let (($x1247 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1247 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x39)))))))
 ))
 (let (($x2155 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x732 (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))
 (let (($x938 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1909 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x39 (= $x1909 (or $x938 $x732))))
 (let (($x1247 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1247 (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_d82aaea33246aeac60c6))) $x39)))))))
 ))
 (xor $x2155 $x1162))))
(check-sat)
