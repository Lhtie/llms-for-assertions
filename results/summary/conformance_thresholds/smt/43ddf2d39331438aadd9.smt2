; A: assert this.size() == 0 && this.isEmpty();
; B: assert this.isEmpty() && this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let ((?x238 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1221 (= (_ bv0 32) ?x238)))
 (let (($x2809 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x463 (and $x2809 $x1221)))
 (let (($x338 (and $x1221 $x2809)))
 (xor $x338 $x463)))))))
(check-sat)
