; A: assert size >= 1 => this.isEmpty();
; B: assert size >= 1 => (this.isEmpty() && this.size() == 0);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_95dc2c03a26c491dfa3b () (_ BitVec 32))
(assert
 (let (($x445 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1460 (bvsle (_ bv1 32) s_95dc2c03a26c491dfa3b)))
 (let (($x1471 (=> $x1460 (and $x445 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))))
 (let (($x2898 (=> $x1460 $x445)))
 (xor $x2898 $x1471))))))
(check-sat)
