; A: assert !this.contains(\result) || \result == null;
; B: assert !this.contains(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2137 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c)))
 (let (($x1913 (not $x2137)))
 (let (($x351 (or $x1913 (= (_ bv0 32) s_c77e345f5816a540dc5c))))
 (xor $x351 $x1913)))))
(check-sat)
