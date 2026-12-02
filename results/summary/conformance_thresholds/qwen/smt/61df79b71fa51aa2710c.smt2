; A: assert this.toArray().length == this.size() + 1;
; B: assert \result.length == this.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x480 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x899 (bvadd ?x480 (_ bv1 32))))
 (let ((?x1956 (s_aea55fbcfc5f94b11e4e s_c77e345f5816a540dc5c)))
 (let (($x136 (= ?x1956 ?x899)))
 (let ((?x1524 (s_aea55fbcfc5f94b11e4e (s_3f1a2453051f56a0050d s_d82aaea33246aeac60c6))))
 (let (($x1094 (= ?x1524 ?x899)))
 (xor $x1094 $x136))))))))
(check-sat)
