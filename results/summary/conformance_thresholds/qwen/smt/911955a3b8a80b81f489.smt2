; A: assert size > 0 => this.isEmpty();
; B: assert this.isEmpty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_95dc2c03a26c491dfa3b () (_ BitVec 32))
(assert
 (let (($x1391 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x2090 (=> (bvslt (_ bv0 32) s_95dc2c03a26c491dfa3b) $x1391)))
 (xor $x2090 $x1391))))
(check-sat)
