; A: assert word != null => !this.contains(word);
; B: assert (word != null && \result) => !this.contains(word);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1454 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc))))
 (let (($x2357 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) s_c77e345f5816a540dc5c) $x1454)))
 (let (($x1971 (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true)))
 (let (($x691 (=> $x1971 $x1454)))
 (xor $x691 $x2357))))))
(check-sat)
