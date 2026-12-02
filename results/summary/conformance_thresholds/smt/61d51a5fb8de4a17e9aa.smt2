; A: assert (index >= 0 && index < this.size()) => \forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i)));
; B: assert (index >= 0 && index < \old(this.size())) => (\forall int i; i > index && i < \old(this.size()); this.get(i).equals(\old(this.get(i))));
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
 (let (($x189 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x5 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1286 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x1286 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x5))))
 ))
 (let ((?x1714 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2800 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2290 (=> (and $x2800 (bvslt s_56d58c19e0e0d67b979a ?x1714)) $x189)))
 (let (($x95 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x5 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1286 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x1286 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x5))))
 ))
 (let ((?x2727 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x494 (=> (and $x2800 (bvslt s_56d58c19e0e0d67b979a ?x2727)) $x95)))
 (xor $x494 $x2290)))))))))
(check-sat)
