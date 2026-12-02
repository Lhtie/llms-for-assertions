; A: assert index >= 0 && index <= \old(this.size()) => \forall int i; index <= i && i < \old(this.size()); this.get(i + 1).equals(\old(this.get(i)));
; B: assert index >= 0 && index <= \old(this.size()) => \forall int j; index <= j && j < \old(this.size()); this.get(j+1).equals(\old(this.get(j)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x825 (forall ((bound_j_0 (_ BitVec 32)) )(let ((?x732 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_j_0)))
 (let (($x2162 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_j_0 (_ bv1 32))) ?x732)))
 (let (($x2358 (bvsle s_56d58c19e0e0d67b979a bound_j_0)))
 (=> (and $x2358 (bvslt bound_j_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x2162)))))
 ))
 (let ((?x988 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1216 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) (bvsle s_56d58c19e0e0d67b979a ?x988))))
 (let (($x2498 (=> $x1216 $x825)))
 (let (($x2486 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x732 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x2162 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x732)))
 (let (($x2358 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x2358 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x2162)))))
 ))
 (let (($x828 (=> $x1216 $x2486)))
 (xor $x828 $x2498))))))))
(check-sat)
