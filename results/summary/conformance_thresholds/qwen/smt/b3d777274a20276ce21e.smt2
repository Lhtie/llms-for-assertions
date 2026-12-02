; A: assert e != null && this.contains(e) => !\result;
; B: assert (e != null && this.contains(e)) => !\result;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x833 (not s_c77e345f5816a540dc5c)))
 (let (($x486 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x785 (=> (and (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true) $x486) $x833)))
 (xor $x785 $x785)))))
(check-sat)
