; A: assert (0 <= index && index < this.size()) => \forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i)));
; B: assert (index >= 0 && index < \old(this.size())) => (\forall int i; i > index && i < \old(this.size()); this.get(i).equals(\old(this.get(i))));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1507 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x331 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x300 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x300 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x331))))
 ))
 (let ((?x1365 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x180 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2497 (=> (and $x180 (bvslt s_56d58c19e0e0d67b979a ?x1365)) $x1507)))
 (let (($x842 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x331 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x300 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x300 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x331))))
 ))
 (let ((?x343 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3438 (=> (and $x180 (bvslt s_56d58c19e0e0d67b979a ?x343)) $x842)))
 (xor $x3438 $x2497)))))))))
(check-sat)
