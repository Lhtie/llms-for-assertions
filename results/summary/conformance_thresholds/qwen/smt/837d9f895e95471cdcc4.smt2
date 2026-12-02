; A: assert \result == \old(this.contains(word));
; B: assert word != null && this.remove(word) == \old(this.contains(word));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_23e5a597290634b00906 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1149 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1411 (= (s_23e5a597290634b00906 s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc) $x1149)))
 (let (($x772 (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x1411)))
 (let (($x833 (= s_c77e345f5816a540dc5c $x1149)))
 (xor $x833 $x772))))))
(check-sat)
