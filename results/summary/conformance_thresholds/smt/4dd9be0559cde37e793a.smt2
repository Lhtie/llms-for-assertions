; A: assert this.size() == 0;
; B: assert this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x1686 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1118 (= (_ bv0 32) ?x1686)))
 (xor $x1118 $x1118))))
(check-sat)
