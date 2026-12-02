; A: assert initialCapacity >= 0 && loadFactor > 0 => this.size() == 0;
; B: assert this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_fe0e7835f341f6eb9379 () (_ BitVec 32))
(declare-fun s_b5bfe4560f87c0419d7b () (_ BitVec 32))
(assert
 (let ((?x1599 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1912 (= (_ bv0 32) ?x1599)))
 (let (($x1951 (bvsle (_ bv0 32) s_b5bfe4560f87c0419d7b)))
 (let (($x2562 (=> (and $x1951 (bvslt (_ bv0 32) s_fe0e7835f341f6eb9379)) $x1912)))
 (xor $x2562 $x1912))))))
(check-sat)
