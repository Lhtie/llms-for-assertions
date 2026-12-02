; A: assert (index >= 0 && index <= this.size() - 1) => \forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i)));
; B: assert (index >= 0 && index < this.size()) => \forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i)));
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
 (let (($x644 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1526 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1627 (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x1627 $x1526))))
 ))
 (let ((?x2861 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x466 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x3122 (=> (and $x466 (bvslt s_56d58c19e0e0d67b979a ?x2861)) $x644)))
 (let (($x902 (=> (and $x466 (bvsle s_56d58c19e0e0d67b979a (bvsub ?x2861 (_ bv1 32)))) $x644)))
 (xor $x902 $x3122)))))))
(check-sat)
