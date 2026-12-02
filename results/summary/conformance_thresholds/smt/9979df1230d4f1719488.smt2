; A: assert e != null => (\result == this.contains(e));
; B: assert e != null => ((\result == !\old(this.contains(e))) && this.contains(e));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x980 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x3101 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x919 (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true)))
 (let (($x3174 (=> $x919 (and (= s_c77e345f5816a540dc5c (not $x3101)) $x980))))
 (let (($x2923 (= s_c77e345f5816a540dc5c $x980)))
 (let (($x1020 (=> $x919 $x2923)))
 (xor $x1020 $x3174))))))))
(check-sat)
