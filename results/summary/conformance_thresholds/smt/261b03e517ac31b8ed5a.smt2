; A: assert this.size() == \old(m.size());
; B: assert this.size() == m.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_9f19300b214ef044b6d1 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1306 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x694 (= ?x1306 (s_f5349e96ee857a554d51 s_9f19300b214ef044b6d1))))
 (let (($x163 (= ?x1306 (s_6ee662ae1630c7b16a0d s_9f19300b214ef044b6d1))))
 (xor $x163 $x694)))))
(check-sat)
