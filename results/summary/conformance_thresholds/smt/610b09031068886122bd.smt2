; A: assert c != null => this.size() == \old(c.size()) + 1;
; B: assert (c != null) => this.size() == c.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1076 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1587 (and (distinct (_ bv0 32) s_c335c0f3153ae23735b9) true)))
 (let (($x1247 (=> $x1587 (= ?x1076 (bvadd (s_f5349e96ee857a554d51 s_c335c0f3153ae23735b9) (_ bv1 32))))))
 (let (($x3285 (=> $x1587 (= ?x1076 (bvadd (s_6ee662ae1630c7b16a0d s_c335c0f3153ae23735b9) (_ bv1 32))))))
 (xor $x3285 $x1247))))))
(check-sat)
