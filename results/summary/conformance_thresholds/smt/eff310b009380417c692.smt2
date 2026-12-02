; A: assert (initialCapacity >= 0) => (this.size() == 0 && this.isEmpty());
; B: assert (initialCapacity >= 0) => (this.isEmpty() && this.size() == 0);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(assert
 (let ((?x1645 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3432 (= (_ bv0 32) ?x1645)))
 (let (($x2038 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x2888 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x637 (=> $x2888 (and $x2038 $x3432))))
 (let (($x1859 (=> $x2888 (and $x3432 $x2038))))
 (xor $x1859 $x637))))))))
(check-sat)
