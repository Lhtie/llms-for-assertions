; A: assert !this.contains(word);
; B: assert (word != null) => !this.contains(word);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2808 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x2624 (not $x2808)))
 (let (($x1110 (=> (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x2624)))
 (xor $x2624 $x1110)))))
(check-sat)
