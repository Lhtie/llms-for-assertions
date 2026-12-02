; A: assert (e != null && this.contains(e)) => !\result;
; B: assert (e != null && \old(this.contains(e))) => !\result;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1316 (not s_c77e345f5816a540dc5c)))
 (let (($x304 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x1641 (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true)))
 (let (($x484 (=> (and $x1641 $x304) $x1316)))
 (let (($x2372 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x1968 (=> (and $x1641 $x2372) $x1316)))
 (xor $x1968 $x484))))))))
(check-sat)
