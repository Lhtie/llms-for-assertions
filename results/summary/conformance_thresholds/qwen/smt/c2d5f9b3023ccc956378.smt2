; A: assert \result.length == this.size() + 1;
; B: assert \result.length == this.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x2167 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x2559 (s_aea55fbcfc5f94b11e4e s_c77e345f5816a540dc5c)))
 (let (($x168 (= ?x2559 ?x2167)))
 (let (($x1332 (= ?x2559 (bvadd ?x2167 (_ bv1 32)))))
 (xor $x1332 $x168))))))
(check-sat)
