; A: assert !this.isEmpty();
; B: assert !this.isEmpty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x828 (not (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6))))
 (xor $x828 $x828)))
(check-sat)
