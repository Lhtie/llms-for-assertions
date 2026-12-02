; A: assert \forall int i; index <= i && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
; B: assert \forall int i; i >= index && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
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
 (let (($x3126 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1651 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let ((?x2076 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1105 (bvslt bound_i_0 ?x2076)))
 (=> (and (bvsge bound_i_0 s_56d58c19e0e0d67b979a) $x1105) $x1651)))))
 ))
 (let (($x3301 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1651 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let ((?x2076 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1105 (bvslt bound_i_0 ?x2076)))
 (let (($x2732 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x2732 $x1105) $x1651))))))
 ))
 (xor $x3301 $x3126))))
(check-sat)
