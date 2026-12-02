; A: assert (index >= 0 && index < \old(this.size())) => (\forall int i; index < i && i < \old(this.size()); this.get(i - 1).equals(\old(this.get(i))));
; B: assert (0 <= index && index < \old(this.size())) => \forall int i; index < i && i < \old(this.size()); this.get(i-1).equals(\old(this.get(i)));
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
 (let (($x1703 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x978 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x498 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub bound_i_0 (_ bv1 32))) ?x978)))
 (let (($x961 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x961 $x498)))))
 ))
 (let ((?x367 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x667 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x929 (=> (and $x667 (bvslt s_56d58c19e0e0d67b979a ?x367)) $x1703)))
 (xor $x929 $x929))))))
(check-sat)
