; A: assert index >= 0 && index <= this.size() => \forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i)));
; B: assert index >= 0 && index <= \old(this.size()) => \forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i)));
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
 (let (($x21 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x8 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x23 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x8)))
 (let (($x17 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x17 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x23)))))
 ))
 (let ((?x7 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x24 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x32 (and $x24 (bvsle s_56d58c19e0e0d67b979a ?x7))))
 (let (($x34 (=> $x32 $x21)))
 (let (($x22 (bvsle s_56d58c19e0e0d67b979a (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))
 (let (($x37 (and $x24 $x22)))
 (let (($x13 (=> $x37 $x21)))
 (xor $x13 $x34))))))))))
(check-sat)
