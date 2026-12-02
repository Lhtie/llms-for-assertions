; A: assert (index >= 0 && index < this.size() && role != null) => \forall int i; i > index && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
; B: assert (index >= 0 && index < \old(this.size()) && role != null) => \forall int i; i > index && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x213 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x572 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x244 (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x244 $x572))))
 ))
 (let (($x1817 (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true)))
 (let ((?x2558 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1292 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x614 (=> (and (and $x1292 (bvslt s_56d58c19e0e0d67b979a ?x2558)) $x1817) $x213)))
 (let ((?x1927 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2903 (=> (and (and $x1292 (bvslt s_56d58c19e0e0d67b979a ?x1927)) $x1817) $x213)))
 (xor $x2903 $x614)))))))))
(check-sat)
