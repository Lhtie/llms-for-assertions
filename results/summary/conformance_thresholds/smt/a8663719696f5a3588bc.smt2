; A: assert initialCapacity >= 0 => (this.isEmpty() && this.size() == 0);
; B: assert initialCapacity >= 0 => this.isEmpty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x208 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1499 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x2706 (=> $x1499 $x208)))
 (let (($x80 (=> $x1499 (and $x208 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))))
 (xor $x80 $x2706))))))
(check-sat)
