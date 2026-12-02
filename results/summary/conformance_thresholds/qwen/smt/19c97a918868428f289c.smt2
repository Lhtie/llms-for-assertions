; A: assert \result != null => this.size() == \old(this.size()) - 1;
; B: assert this.size() == \old(this.size()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x645 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1052 (= ?x645 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1174 (=> (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x1052)))
 (xor $x1174 $x1052)))))
(check-sat)
