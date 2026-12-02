; A: assert (0 <= index && index < \old(this.size())) => (\forall int i; index < i && i < \old(this.size()); this.get(i - 1).equals(\old(this.get(i))));
; B: assert (index >= 0 && index < \old(this.size())) => \forall int i; index < i && i < \old(this.size()); this.get(i - 1).equals(\old(this.get(i)));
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
 (let (($x13 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x12 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1286 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub bound_i_0 (_ bv1 32))) ?x12)))
 (let (($x21 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x21 $x1286)))))
 ))
 (let ((?x10 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x15 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x92 (=> (and $x15 (bvslt s_56d58c19e0e0d67b979a ?x10)) $x13)))
 (xor $x92 $x92))))))
(check-sat)
