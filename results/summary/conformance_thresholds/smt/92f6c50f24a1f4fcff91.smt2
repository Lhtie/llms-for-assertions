; A: assert initialCapacity >= 0 => this.isEmpty();
; B: assert initialCapacity >= 0 => this.isEmpty() && this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(assert
 (let (($x850 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x2903 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x2365 (=> $x2903 (and $x850 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))))
 (let (($x815 (=> $x2903 $x850)))
 (xor $x815 $x2365))))))
(check-sat)
