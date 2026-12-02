; A: assert \result.size() == this.size() + 1;
; B: assert \result.size() == this.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x120 (s_f5349e96ee857a554d51 s_c77e345f5816a540dc5c)))
 (let (($x537 (= ?x120 (bvadd (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (xor $x537 $x537))))
(check-sat)
