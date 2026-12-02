; A: assert (!\old(this.contains(e))) => (!\result);
; B: assert (!\old(this.contains(e))) => \result == false;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2942 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x563 (not $x2942)))
 (let (($x994 (=> $x563 (= s_c77e345f5816a540dc5c false))))
 (let (($x282 (not s_c77e345f5816a540dc5c)))
 (let (($x2562 (=> $x563 $x282)))
 (xor $x2562 $x994)))))))
(check-sat)
