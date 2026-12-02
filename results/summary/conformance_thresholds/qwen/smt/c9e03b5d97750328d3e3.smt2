; A: assert (\old(this.contains(o)) => \result == true) && (!\old(this.contains(o)) => \result == false);
; B: assert (this.contains(o) => \result == true) && (!this.contains(o) => \result == false);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x623 (= s_c77e345f5816a540dc5c false)))
 (let (($x480 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x2710 (not $x480)))
 (let (($x1940 (and (=> $x480 (= s_c77e345f5816a540dc5c true)) (=> $x2710 $x623))))
 (let (($x935 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x2559 (not $x935)))
 (let (($x118 (and (=> $x935 (= s_c77e345f5816a540dc5c true)) (=> $x2559 $x623))))
 (xor $x118 $x1940)))))))))
(check-sat)
