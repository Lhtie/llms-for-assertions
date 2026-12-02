; A: assert \result.length == this.size() + 1;
; B: assert \result.length == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1901 (s_aea55fbcfc5f94b11e4e s_c77e345f5816a540dc5c)))
 (let (($x2627 (= ?x1901 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x132 (= ?x1901 (bvadd (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (xor $x132 $x2627)))))
(check-sat)
