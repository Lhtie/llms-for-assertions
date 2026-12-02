; A: assert (word != null && !\old(this.contains(word))) => \result;
; B: assert (word != null && !\old(this.contains(word))) => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1110 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc))))
 (let (($x2634 (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x1110)))
 (let (($x2120 (=> $x2634 (= s_c77e345f5816a540dc5c true))))
 (let (($x1201 (=> $x2634 s_c77e345f5816a540dc5c)))
 (xor $x1201 $x2120))))))
(check-sat)
