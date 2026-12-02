; A: assert this.size() == c.size();
; B: assert this.size() == \old(c.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x2167 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1932 (= ?x2167 (s_6ee662ae1630c7b16a0d s_c335c0f3153ae23735b9))))
 (let (($x232 (= ?x2167 (s_f5349e96ee857a554d51 s_c335c0f3153ae23735b9))))
 (xor $x232 $x1932)))))
(check-sat)
