; A: assert this.isEmpty() && this.size() == 0;
; B: assert this.isEmpty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x445 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x289 (and $x445 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (xor $x289 $x445))))
(check-sat)
