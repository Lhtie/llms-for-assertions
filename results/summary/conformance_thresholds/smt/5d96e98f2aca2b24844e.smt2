; A: assert (initialCapacity >= 0 && loadFactor > 0) => (this.size() == 0 && this.isEmpty());
; B: assert (initialCapacity >= 0 && loadFactor > 0) => this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_fe0e7835f341f6eb9379 () (_ BitVec 32))
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let ((?x1306 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1305 (= (_ bv0 32) ?x1306)))
 (let (($x1687 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x330 (and $x1687 (bvslt (_ bv0 32) s_fe0e7835f341f6eb9379))))
 (let (($x1818 (=> $x330 $x1305)))
 (let (($x942 (=> $x330 (and $x1305 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))))
 (xor $x942 $x1818))))))))
(check-sat)
