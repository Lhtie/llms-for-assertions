; A: assert (index >= 0 && index <= \old(this.size())) => \forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i)));
; B: assert (index >= 0 && index <= \old(this.size())) => \forall int i; index <= i && i < \old(this.size()); this.get(i + 1).equals(\old(this.get(i)));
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
 (let (($x195 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2829 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x3506 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x2829)))
 (let (($x1452 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x1452 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x3506)))))
 ))
 (let ((?x1840 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2533 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) (bvsle s_56d58c19e0e0d67b979a ?x1840))))
 (let (($x1025 (=> $x2533 $x195)))
 (xor $x1025 $x1025))))))
(check-sat)
