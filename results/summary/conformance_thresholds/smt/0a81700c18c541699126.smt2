; A: assert (c != null) => this.size() == c.size() + 1;
; B: assert c != null => this.size() == c.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x1481 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2260 (=> (and (distinct (_ bv0 32) s_c335c0f3153ae23735b9) true) (= ?x1481 (bvadd (s_f5349e96ee857a554d51 s_c335c0f3153ae23735b9) (_ bv1 32))))))
 (xor $x2260 $x2260))))
(check-sat)
