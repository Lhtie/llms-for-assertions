; A: assert \old(!this.contains(e)) => this.size() == \old(this.size()) + 1;
; B: assert this.add(e) => this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_2f48fec9228e1e97df6a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x420 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1147 (= ?x420 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2490 (s_2f48fec9228e1e97df6a s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x1090 (=> $x2490 $x1147)))
 (let (($x1577 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x2327 (=> (not $x1577) $x1147)))
 (xor $x2327 $x1090))))))))
(check-sat)
