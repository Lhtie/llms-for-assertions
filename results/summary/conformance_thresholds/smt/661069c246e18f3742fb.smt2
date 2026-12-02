; A: assert this.getFirst().equals(e);
; B: assert (this.getFirst() == e) || (this.getFirst() != null && this.getFirst().equals(e));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_1b807fe690cfe10547e8 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x514 (s_1b807fe690cfe10547e8 s_d82aaea33246aeac60c6)))
 (let (($x1513 (s_3f9d4b916efcf28b397a ?x514 s_0e232f9a67dcc3a77005)))
 (let (($x8 (= ?x514 s_0e232f9a67dcc3a77005)))
 (let (($x337 (or $x8 (and (and (distinct (_ bv0 32) ?x514) true) $x1513))))
 (xor $x1513 $x337))))))
(check-sat)
