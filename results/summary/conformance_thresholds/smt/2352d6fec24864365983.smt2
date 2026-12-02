; A: assert (index>=0 && index<\old(this.size())) => \forall int j; j>index && j<\old(this.size()); this.get(j).equals(\old(this.get(j)));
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
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2557 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1061 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1888 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x1888 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x1061))))
 ))
 (let ((?x1927 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1292 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2446 (=> (and $x1292 (bvslt s_56d58c19e0e0d67b979a ?x1927)) $x2557)))
 (let (($x1897 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x1061 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_j_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_j_0))))
 (let (($x1888 (bvsgt bound_j_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x1888 (bvslt bound_j_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x1061))))
 ))
 (let ((?x2368 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x928 (=> (and $x1292 (bvslt s_56d58c19e0e0d67b979a ?x2368)) $x1897)))
 (xor $x928 $x2446)))))))))
(check-sat)
