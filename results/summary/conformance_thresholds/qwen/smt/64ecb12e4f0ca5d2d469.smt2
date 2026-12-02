; A: assert \old(this.contains(o)) => \result == true;
; B: assert this.contains(o) => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1959 (= s_c77e345f5816a540dc5c true)))
 (let (($x1869 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1130 (=> $x1869 $x1959)))
 (let (($x33 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1110 (=> $x33 $x1959)))
 (xor $x1110 $x1130)))))))
(check-sat)
