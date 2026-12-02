; A: assert this.size() == 0;
; B: assert this.size() == 0 && this.isEmpty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x651 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let ((?x1306 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1305 (= (_ bv0 32) ?x1306)))
 (let (($x1818 (and $x1305 $x651)))
 (xor $x1305 $x1818))))))
(check-sat)
