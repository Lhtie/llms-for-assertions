; A: assert e != null && !\old(this.contains(e)) => \result;
; B: assert e != null && !\old(this.contains(e)) => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2733 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005))))
 (let (($x1867 (and (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true) $x2733)))
 (let (($x1604 (=> $x1867 (= s_c77e345f5816a540dc5c true))))
 (let (($x1432 (=> $x1867 s_c77e345f5816a540dc5c)))
 (xor $x1432 $x1604))))))
(check-sat)
