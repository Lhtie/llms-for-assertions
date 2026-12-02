; A: assert (initialCapacity >= 0 && loadFactor > 0) => (this.isEmpty() && this.size() == 0);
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
 (let ((?x1713 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1818 (= (_ bv0 32) ?x1713)))
 (let (($x638 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x289 (and $x638 (bvslt (_ bv0 32) s_fe0e7835f341f6eb9379))))
 (let (($x2777 (=> $x289 $x1818)))
 (let (($x1011 (=> $x289 (and (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6) $x1818))))
 (xor $x1011 $x2777))))))))
(check-sat)
