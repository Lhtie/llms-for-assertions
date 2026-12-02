; A: assert \result => this.contains(word) == \old(this.contains(word));
; B: assert \result => \old(this.contains(word));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x967 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1158 (=> s_c77e345f5816a540dc5c $x967)))
 (let (($x429 (= (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc) $x967)))
 (let (($x772 (=> s_c77e345f5816a540dc5c $x429)))
 (xor $x772 $x1158))))))
(check-sat)
