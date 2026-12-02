; A: assert \forall int i; 0 <= i && i < this.size(); this.get(i) == (\old(this.get(i)) && !set.get(i));
; B: assert \forall int i; 0 <= i && i < this.size(); set.get(i) => !this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_149d6d29f9efd87ba479 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x938 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1708 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x829 (not $x1708)))
 (let (($x523 (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))
 (let (($x1078 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x826 (and $x1078 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> (and $x826 $x523) $x829)))))))
 ))
 (let (($x1414 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x523 (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))
 (let (($x1545 (not $x523)))
 (let (($x1708 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1558 (= $x1708 (and (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0) $x1545))))
 (let (($x1078 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x826 (and $x1078 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x826 $x1558))))))))
 ))
 (xor $x1414 $x938))))
(check-sat)
