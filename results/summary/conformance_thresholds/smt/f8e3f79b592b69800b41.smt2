; A: assert (index >= 0 && index < \old(this.size())) => \forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i)));
; B: assert (index>=0 && index<\old(this.size())) => \forall int j; j>index && j<\old(this.size()); this.get(j).equals(\old(this.get(j)));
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
 (let (($x3083 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x1456 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_j_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_j_0))))
 (let (($x2424 (bvsgt bound_j_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x2424 (bvslt bound_j_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x1456))))
 ))
 (let ((?x838 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x180 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x652 (and $x180 (bvslt s_56d58c19e0e0d67b979a ?x838))))
 (let (($x518 (=> $x652 $x3083)))
 (let (($x369 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1456 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x2424 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x2424 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x1456))))
 ))
 (let (($x3451 (=> $x652 $x369)))
 (xor $x3451 $x518)))))))))
(check-sat)
