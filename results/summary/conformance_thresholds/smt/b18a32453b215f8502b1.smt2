; A: assert (element != null) => this.contains(element);
; B: assert element != null => this.contains(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2885 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x445 (=> (and (distinct (_ bv0 32) s_b89776d22c730df59324) true) $x2885)))
 (xor $x445 $x445))))
(check-sat)
