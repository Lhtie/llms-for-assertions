; A: assert word != null && !\result;
; B: assert !\old(this.contains(word)) => \result == false;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2552 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x833 (=> (not $x2552) (= s_c77e345f5816a540dc5c false))))
 (let (($x429 (not s_c77e345f5816a540dc5c)))
 (let (($x1848 (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x429)))
 (xor $x1848 $x833))))))
(check-sat)
