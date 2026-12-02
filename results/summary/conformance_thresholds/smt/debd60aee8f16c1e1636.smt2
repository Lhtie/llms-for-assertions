; A: assert (e != null) => (this.size() == \old(this.size()) + 1);
; B: assert (e != null) => (this.size() == \old(this.size()) + 1);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let ((?x1392 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1134 (=> (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true) (= ?x1392 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (xor $x1134 $x1134))))
(check-sat)
