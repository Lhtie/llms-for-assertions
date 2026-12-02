; A: assert this.size() == 0;
; B: assert this.isEmpty() && this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let ((?x3286 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1145 (= (_ bv0 32) ?x3286)))
 (let (($x2877 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1197 (and $x2877 $x1145)))
 (xor $x1145 $x1197))))))
(check-sat)
