; A: assert initialCapacity >= 0 && loadFactor > 0 => this.size() == 0;
; B: assert (\old(initialCapacity) >= 0 && \old(loadFactor) > 0) => this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_fe0e7835f341f6eb9379 () (_ BitVec 32))
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(assert
 (let (($x56 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x920 (=> (and $x56 (bvslt (_ bv0 32) s_fe0e7835f341f6eb9379)) (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (xor $x920 $x920))))
(check-sat)
