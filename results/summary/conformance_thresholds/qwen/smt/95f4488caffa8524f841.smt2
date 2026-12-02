; A: assert this.get(this.size() - 1).equals(e) && \old(this.size()) + 1 == this.size();
; B: assert this.get(0).equals(e) || \old(this.size()) == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x587 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (_ bv0 32)) s_0e232f9a67dcc3a77005)))
 (let (($x2113 (or $x587 (= (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (let ((?x743 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2130 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub ?x743 (_ bv1 32))) s_0e232f9a67dcc3a77005)))
 (let (($x1967 (and $x2130 (= (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)) ?x743))))
 (xor $x1967 $x2113)))))))
(check-sat)
