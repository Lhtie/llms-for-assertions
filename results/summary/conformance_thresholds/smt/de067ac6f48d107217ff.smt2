; A: assert (0 <= index && index < this.size()) => (\forall int i; index < i && i < this.size(); this.get(i).equals(\old(this.get(i))));
; B: assert (index >= 0 && index < \old(this.size())) => \forall int i; i > index && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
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
 (let (($x82 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x52 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x30 (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x30 $x52))))
 ))
 (let ((?x489 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1287 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2291 (=> (and $x1287 (bvslt s_56d58c19e0e0d67b979a ?x489)) $x82)))
 (let (($x90 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x52 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x398 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x398 $x52))))
 ))
 (let ((?x2290 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1499 (=> (and $x1287 (bvslt s_56d58c19e0e0d67b979a ?x2290)) $x90)))
 (xor $x1499 $x2291)))))))))
(check-sat)
