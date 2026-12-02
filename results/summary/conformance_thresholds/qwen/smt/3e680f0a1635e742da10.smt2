; A: assert (\old(this.contains(o)) => \result == true);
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
 (let (($x9 (= s_c77e345f5816a540dc5c true)))
 (let (($x11 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x12 (=> $x11 $x9)))
 (let (($x7 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x10 (=> $x7 $x9)))
 (xor $x10 $x12)))))))
(check-sat)
