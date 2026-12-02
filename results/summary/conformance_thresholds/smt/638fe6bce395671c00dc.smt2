; A: assert (initialCapacity >= 0 && loadFactor > 0) => (this.isEmpty() && this.size() == 0);
; B: assert (initialCapacity >= 0 && loadFactor > 0) => (this.size() == 0 && this.isEmpty());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_fe0e7835f341f6eb9379 () (_ BitVec 32))
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(assert
 (let (($x2877 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let ((?x3286 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1145 (= (_ bv0 32) ?x3286)))
 (let (($x3056 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x2372 (and $x3056 (bvslt (_ bv0 32) s_fe0e7835f341f6eb9379))))
 (let (($x84 (=> $x2372 (and $x1145 $x2877))))
 (let (($x1456 (=> $x2372 (and $x2877 $x1145))))
 (xor $x1456 $x84)))))))))
(check-sat)
