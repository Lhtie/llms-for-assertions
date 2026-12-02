; A: assert e != null => \result == true && this.size() == \old(this.size()) + 1;
; B: assert e != null => \result && this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let ((?x1960 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x800 (= ?x1960 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2651 (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true)))
 (let (($x2395 (=> $x2651 (and s_c77e345f5816a540dc5c $x800))))
 (let (($x1783 (=> $x2651 (and (= s_c77e345f5816a540dc5c true) $x800))))
 (xor $x1783 $x2395)))))))
(check-sat)
