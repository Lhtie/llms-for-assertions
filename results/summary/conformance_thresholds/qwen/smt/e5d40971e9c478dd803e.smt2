; A: assert \forall int i; i>=index && i<\old(this.size()); this.get(i).equals(\old(this.get(i+1)));
; B: assert \forall int i; index<=i && i<\old(this.size()); this.get(i).equals(\old(this.get(i+1)));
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
 (let (($x2010 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x973 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1258 (s_3f9d4b916efcf28b397a ?x973 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))))))
 (let ((?x2662 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1871 (bvslt bound_i_0 ?x2662)))
 (let (($x429 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x429 $x1871) $x1258)))))))
 ))
 (let (($x2470 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x973 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1258 (s_3f9d4b916efcf28b397a ?x973 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))))))
 (let ((?x2662 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1871 (bvslt bound_i_0 ?x2662)))
 (=> (and (bvsge bound_i_0 s_56d58c19e0e0d67b979a) $x1871) $x1258))))))
 ))
 (xor $x2470 $x2010))))
(check-sat)
