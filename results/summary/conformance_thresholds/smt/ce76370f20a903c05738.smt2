; A: assert this.size() == 0 && this.isEmpty();
; B: assert this.isEmpty() && this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let ((?x492 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1057 (= (_ bv0 32) ?x492)))
 (let (($x2680 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x2541 (and $x2680 $x1057)))
 (let (($x1827 (and $x1057 $x2680)))
 (xor $x1827 $x2541)))))))
(check-sat)
