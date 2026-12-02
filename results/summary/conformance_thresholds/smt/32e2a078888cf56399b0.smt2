; A: assert (!\old(this.contains(word)) => \result);
; B: assert (!\old(this.contains(word))) => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2303 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1110 (not $x2303)))
 (let (($x1247 (=> $x1110 (= s_c77e345f5816a540dc5c true))))
 (let (($x1583 (=> $x1110 s_c77e345f5816a540dc5c)))
 (xor $x1583 $x1247))))))
(check-sat)
