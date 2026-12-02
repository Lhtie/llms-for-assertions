; A: assert (\old(!this.contains(object)) && index >= 0 && index <= \old(this.size())) => this.get(index).equals(object);
; B: assert (index >= 0 && index <= \old(this.size()) && !\old(this.contains(object))) => this.get(index).equals(object);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_ccaa20664de623fc9bbb () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x704 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_ccaa20664de623fc9bbb)))
 (let (($x2851 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_ccaa20664de623fc9bbb))))
 (let (($x498 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x2558 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1539 (=> (and (and $x2558 $x498) $x2851) $x704)))
 (let (($x160 (=> (and (and $x2851 $x2558) $x498) $x704)))
 (xor $x160 $x1539))))))))
(check-sat)
