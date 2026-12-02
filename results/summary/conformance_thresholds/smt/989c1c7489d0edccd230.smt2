; A: assert this.get(this.size() - 1).equals(\result);
; B: assert this.get(this.size() - 1).equals(item);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3867654abf3f1cbaa48 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x1216 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x3393 (s_3f9d4b916efcf28b397a ?x1216 s_d3867654abf3f1cbaa48)))
 (let (($x3598 (s_3f9d4b916efcf28b397a ?x1216 s_c77e345f5816a540dc5c)))
 (xor $x3598 $x3393)))))
(check-sat)
