; A: assert \old(this.size()) - 1 == this.size();
; B: assert \result => \old(this.size()) == this.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let ((?x1235 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1352 (=> s_c77e345f5816a540dc5c (= ?x1235 (bvadd (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let ((?x833 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2067 (= (bvsub ?x1235 (_ bv1 32)) ?x833)))
 (xor $x2067 $x1352))))))
(check-sat)
