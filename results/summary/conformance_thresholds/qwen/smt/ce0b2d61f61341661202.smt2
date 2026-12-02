; A: assert word != null && !\old(this.contains(word)) => \result == true;
; B: assert !\old(this.contains(word)) => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1956 (= s_c77e345f5816a540dc5c true)))
 (let (($x39 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x2713 (not $x39)))
 (let (($x420 (=> $x2713 $x1956)))
 (let (($x645 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x2713) $x1956)))
 (xor $x645 $x420)))))))
(check-sat)
