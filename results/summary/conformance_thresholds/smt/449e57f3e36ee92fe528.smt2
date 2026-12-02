; A: assert \result => this.size() == \old(this.size()) + 1;
; B: assert \result => this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let ((?x2066 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2374 (=> s_c77e345f5816a540dc5c (= ?x2066 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (xor $x2374 $x2374))))
(check-sat)
