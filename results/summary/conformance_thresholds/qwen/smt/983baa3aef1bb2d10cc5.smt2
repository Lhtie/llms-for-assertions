; A: assert \forall int i; index<=i && i<\old(this.size()); this.get(i).equals(\old(this.get(i+1)));
; B: assert \forall int i; index<=i && i<\old(this.size()); this.get(i+1).equals(\old(this.get(i)));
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
 (let (($x1194 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x304 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x2470 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x304)))
 (let (($x1258 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (let (($x1033 (and $x1258 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x1033 $x2470))))))
 ))
 (let (($x2490 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x782 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x975 (s_3f9d4b916efcf28b397a ?x782 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))))))
 (let (($x1258 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (let (($x1033 (and $x1258 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x1033 $x975))))))
 ))
 (xor $x2490 $x1194))))
(check-sat)
