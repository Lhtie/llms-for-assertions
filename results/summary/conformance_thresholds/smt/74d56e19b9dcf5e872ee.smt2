; A: assert (index >= 0 && index < \old(this.size()) && role != null) => \forall int i; i > index && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
; B: assert (0 <= index && index < \old(this.size()) && role != null) => \forall int i; i > index && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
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
(assert
 (let (($x2665 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x340 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x3419 (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x3419 $x340))))
 ))
 (let ((?x838 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x180 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x588 (and (and $x180 (bvslt s_56d58c19e0e0d67b979a ?x838)) (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true))))
 (let (($x1646 (=> $x588 $x2665)))
 (xor $x1646 $x1646)))))))
(check-sat)
