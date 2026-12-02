; A: assert nbits >= 0 => this.isEmpty();
; B: assert nbits >= 0 => this.cardinality() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_da3fd19a812191ae70f2 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_226b5f621901d99eb65b () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x93 (bvsle (_ bv0 32) s_226b5f621901d99eb65b)))
 (let (($x1318 (=> $x93 (= (_ bv0 32) (s_da3fd19a812191ae70f2 s_d82aaea33246aeac60c6)))))
 (let (($x857 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x650 (=> $x93 $x857)))
 (xor $x650 $x1318))))))
(check-sat)
