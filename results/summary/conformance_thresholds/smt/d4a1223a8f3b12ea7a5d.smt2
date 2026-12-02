; A: assert this.isEmpty();
; B: assert this.size() == 0 && this.isEmpty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2885 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x691 (and (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)) $x2885)))
 (xor $x2885 $x691))))
(check-sat)
