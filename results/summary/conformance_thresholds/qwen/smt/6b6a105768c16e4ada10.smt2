; A: assert \old(this.size()) - this.size() == 1;
; B: assert \result => \old(this.size()) == this.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let ((?x2733 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2089 (=> s_c77e345f5816a540dc5c (= ?x2733 (bvadd (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x1604 (= (_ bv1 32) (bvsub ?x2733 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (xor $x1604 $x2089)))))
(check-sat)
