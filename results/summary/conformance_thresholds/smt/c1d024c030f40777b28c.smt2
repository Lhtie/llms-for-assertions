; A: assert this.size() == 0 && this.isEmpty();
; B: assert this.isEmpty() && this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let ((?x3524 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2722 (= (_ bv0 32) ?x3524)))
 (let (($x681 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1195 (and $x681 $x2722)))
 (let (($x1339 (and $x2722 $x681)))
 (xor $x1339 $x1195)))))))
(check-sat)
