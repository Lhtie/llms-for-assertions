; A: assert this.peekFirst().equals(e);
; B: assert this.getFirst().equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_1b807fe690cfe10547e8 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_4de54e31705338dc2340 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2759 (s_3f9d4b916efcf28b397a (s_1b807fe690cfe10547e8 s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x3182 (s_3f9d4b916efcf28b397a (s_4de54e31705338dc2340 s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (xor $x3182 $x2759))))
(check-sat)
