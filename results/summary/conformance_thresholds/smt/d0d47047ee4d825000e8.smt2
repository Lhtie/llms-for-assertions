; A: assert this.peekEdge() == edge;
; B: assert this.peekEdge().equals(edge);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_60a7112e158ea7bb248a () (_ BitVec 32))
(declare-fun s_5e7c7f6cd0d8a4a26fdd ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x942 (s_5e7c7f6cd0d8a4a26fdd s_d82aaea33246aeac60c6)))
 (let (($x1539 (s_3f9d4b916efcf28b397a ?x942 s_60a7112e158ea7bb248a)))
 (let (($x1292 (= ?x942 s_60a7112e158ea7bb248a)))
 (xor $x1292 $x1539)))))
(check-sat)
