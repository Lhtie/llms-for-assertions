; A: assert !this.contains(o);
; B: assert !this.contains(o);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x709 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054))))
 (xor $x709 $x709)))
(check-sat)
