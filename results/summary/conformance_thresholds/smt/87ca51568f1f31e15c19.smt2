; A: assert \result == null || !this.contains(\result);
; B: assert (\result != null) => !this.contains(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2387 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x717 (=> (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x2387)))
 (let (($x919 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x3176 (or $x919 $x2387)))
 (xor $x3176 $x717))))))
(check-sat)
