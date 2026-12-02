; A: assert this.cardinality() == 0;
; B: assert this.cardinality() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_da3fd19a812191ae70f2 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x2052 (s_da3fd19a812191ae70f2 s_d82aaea33246aeac60c6)))
 (let (($x183 (= (_ bv0 32) ?x2052)))
 (xor $x183 $x183))))
(check-sat)
