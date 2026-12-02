; A: assert \result == (e != null && !this.contains(e));
; B: assert \result == (e != null && !\old(this.contains(e)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x2584 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005))))
 (let (($x919 (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true)))
 (let (($x2652 (= s_c77e345f5816a540dc5c (and $x919 $x2584))))
 (let (($x955 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005))))
 (let (($x2017 (= s_c77e345f5816a540dc5c (and $x919 $x955))))
 (xor $x2017 $x2652)))))))
(check-sat)
