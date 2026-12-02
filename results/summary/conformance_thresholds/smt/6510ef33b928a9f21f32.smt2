; A: assert (0 <= index && index < \old(this.size())) => ( (\forall int i; index < i && i < \old(this.size()); this.get(i-1).equals(\old(this.get(i)))) && this.size() == \old(this.size()) - 1 );
; B: assert (0 <= index && index < \old(this.size())) => \forall int i; index < i && i < \old(this.size()); this.get(i-1).equals(\old(this.get(i)));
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
 (let (($x2372 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x3491 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x3056 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub bound_i_0 (_ bv1 32))) ?x3491)))
 (let (($x337 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x337 $x3056)))))
 ))
 (let ((?x3451 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2913 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1531 (and $x2913 (bvslt s_56d58c19e0e0d67b979a ?x3451))))
 (let (($x2407 (=> $x1531 $x2372)))
 (let (($x3454 (and $x2372 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (bvsub ?x3451 (_ bv1 32))))))
 (let (($x3023 (=> $x1531 $x3454)))
 (xor $x3023 $x2407)))))))))
(check-sat)
