; A: assert this.size() == 0 && this.isEmpty();
; B: assert this.isEmpty() && this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let ((?x1035 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1572 (= (_ bv0 32) ?x1035)))
 (let (($x2885 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1623 (and $x2885 $x1572)))
 (let (($x691 (and $x1572 $x2885)))
 (xor $x691 $x1623)))))))
(check-sat)
