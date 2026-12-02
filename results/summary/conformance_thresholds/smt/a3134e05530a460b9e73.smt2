; A: assert (initialCapacity >= 0 && capacityIncrement >= 0) => (this.isEmpty() && this.size() == 0);
; B: assert (initialCapacity >= 0 && capacityIncrement >= 0) => this.isEmpty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_3927fe3a2b9b6674419d () (_ BitVec 32))
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2883 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1614 (and (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b) (bvsle (_ bv0 32) s_3927fe3a2b9b6674419d))))
 (let (($x1464 (=> $x1614 $x2883)))
 (let (($x462 (=> $x1614 (and $x2883 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))))
 (xor $x462 $x1464))))))
(check-sat)
