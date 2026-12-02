; A: assert word != null && !\result;
; B: assert word != null && !\old(this.contains(word)) => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1960 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc))))
 (let (($x1352 (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true)))
 (let (($x2010 (=> (and $x1352 $x1960) (= s_c77e345f5816a540dc5c true))))
 (let (($x429 (not s_c77e345f5816a540dc5c)))
 (let (($x1432 (and $x1352 $x429)))
 (xor $x1432 $x2010)))))))
(check-sat)
