; A: assert \forall int i; index < i && i < \old(this.size()); this.get(i - 1).equals(\old(this.get(i)));
; B: assert (0 <= index && index < \old(this.size())) => ( \forall int i; index < i && i < \old(this.size()); this.get(i-1).equals(\old(this.get(i))) ) && ( \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i))) ) && this.size() == \old(this.size()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let ((?x3506 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x369 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2533 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1519 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x2533)))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 s_56d58c19e0e0d67b979a)) $x1519))))
 ))
 (let (($x2054 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2533 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1382 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub bound_i_0 (_ bv1 32))) ?x2533)))
 (let (($x1557 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x1557 $x1382)))))
 ))
 (let (($x127 (and (and $x2054 $x369) (= ?x3506 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let ((?x1011 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x37 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x245 (=> (and $x37 (bvslt s_56d58c19e0e0d67b979a ?x1011)) $x127)))
 (xor $x2054 $x245)))))))))
(check-sat)
