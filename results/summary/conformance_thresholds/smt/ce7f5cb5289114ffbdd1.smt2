; A: assert (0 <= index && index < this.size()) => \forall int i; index < i && i < this.size(); this.get(i).equals(\old(this.get(i)));
; B: assert (0 <= index && index < this.size()) => \forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x2785 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x3315 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let ((?x3620 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3598 (bvslt bound_i_0 ?x3620)))
 (=> (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) $x3598) $x3315)))))
 ))
 (let ((?x3620 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x665 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2163 (and $x665 (bvslt s_56d58c19e0e0d67b979a ?x3620))))
 (let (($x625 (=> $x2163 $x2785)))
 (let (($x2483 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x3315 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let ((?x3620 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3598 (bvslt bound_i_0 ?x3620)))
 (=> (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) $x3598) $x3315)))))
 ))
 (let (($x1424 (=> $x2163 $x2483)))
 (xor $x1424 $x625)))))))))
(check-sat)
