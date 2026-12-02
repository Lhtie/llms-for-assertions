; A: assert c != null => !this.equals(c);
; B: assert c != null => !this.equals(c);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1767 (not (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_c335c0f3153ae23735b9))))
 (let (($x2461 (=> (and (distinct (_ bv0 32) s_c335c0f3153ae23735b9) true) $x1767)))
 (xor $x2461 $x2461))))
(check-sat)
