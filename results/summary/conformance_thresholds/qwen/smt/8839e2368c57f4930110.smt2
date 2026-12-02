; A: assert \forall int i; 0<=i && i<=index; this.get(i).equals(\old(this.get(i)));
; B: assert \forall int i; 0<=i && i<index; this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x2395 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x232 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 s_56d58c19e0e0d67b979a)) $x232)))
 ))
 (let (($x843 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x232 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x884 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x2155 (and $x884 (bvsle bound_i_0 s_56d58c19e0e0d67b979a))))
 (=> $x2155 $x232)))))
 ))
 (xor $x843 $x2395))))
(check-sat)
