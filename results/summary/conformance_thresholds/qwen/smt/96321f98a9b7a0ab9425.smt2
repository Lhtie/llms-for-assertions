; A: assert !this.contains(o);
; B: assert \result == true => !this.contains(o);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x2449 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1158 (not $x2449)))
 (let (($x2372 (=> (= s_c77e345f5816a540dc5c true) $x1158)))
 (xor $x1158 $x2372)))))
(check-sat)
