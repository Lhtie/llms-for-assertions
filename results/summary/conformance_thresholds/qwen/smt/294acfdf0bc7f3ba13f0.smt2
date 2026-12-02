; A: assert e != null && \old(!this.contains(e)) && this.contains(e);
; B: assert e != null && this.contains(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1517 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x923 (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true)))
 (let (($x1358 (and $x923 $x1517)))
 (let (($x116 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005))))
 (let (($x737 (and (and $x923 $x116) $x1517)))
 (xor $x737 $x1358)))))))
(check-sat)
