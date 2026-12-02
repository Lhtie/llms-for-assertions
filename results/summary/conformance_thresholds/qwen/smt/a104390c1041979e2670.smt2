; A: assert \forall int i; index<=i && i<\old(this.size()); this.get(i+1).equals(\old(this.get(i)));
; B: assert \forall int i; index<i && i<\old(this.size()); this.get(i).equals(\old(this.get(i-1)));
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
 (let (($x1867 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x782 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x320 (s_3f9d4b916efcf28b397a ?x782 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (bvsub bound_i_0 (_ bv1 32))))))
 (let ((?x1348 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1228 (bvslt bound_i_0 ?x1348)))
 (=> (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) $x1228) $x320))))))
 ))
 (let (($x1194 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x304 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x2470 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x304)))
 (let ((?x1348 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1228 (bvslt bound_i_0 ?x1348)))
 (let (($x1258 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x1258 $x1228) $x2470)))))))
 ))
 (xor $x1194 $x1867))))
(check-sat)
