; A: assert (0 <= index && index <= \old(this.size()) && !\old(this.contains(object))) => \forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i)));
; B: assert (0 <= index && index <= \old(this.size()) && !\old(this.contains(object))) => (\forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i))));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_ccaa20664de623fc9bbb () (_ BitVec 32))
(assert
 (let (($x819 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2370 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x2860 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x2370)))
 (let (($x1559 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x1559 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x2860)))))
 ))
 (let (($x2851 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_ccaa20664de623fc9bbb))))
 (let ((?x1292 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x498 (bvsle s_56d58c19e0e0d67b979a ?x1292)))
 (let (($x2558 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x338 (=> (and (and $x2558 $x498) $x2851) $x819)))
 (xor $x338 $x338))))))))
(check-sat)
