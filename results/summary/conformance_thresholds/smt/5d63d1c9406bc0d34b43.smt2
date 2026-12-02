; A: assert (!\old(this.contains(e))) => this.size() == \old(this.size());
; B: assert (!\old(this.contains(e))) => this.size() == \old(this.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let (($x1297 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x804 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x2236 (=> (not $x804) $x1297)))
 (xor $x2236 $x2236)))))
(check-sat)
