; A: assert (!\old(this.contains(e))) => !\result;
; B: assert (!\old(this.contains(e))) => \result == false;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1599 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x3174 (not $x1599)))
 (let (($x1689 (=> $x3174 (= s_c77e345f5816a540dc5c false))))
 (let (($x1377 (not s_c77e345f5816a540dc5c)))
 (let (($x3379 (=> $x3174 $x1377)))
 (xor $x3379 $x1689)))))))
(check-sat)
