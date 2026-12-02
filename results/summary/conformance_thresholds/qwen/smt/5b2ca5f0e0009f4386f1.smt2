; A: assert this.peekEdge().equals(edge);
; B: assert this.getEdgePath().get(this.getEdgeCount() - 1).equals(edge);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_60a7112e158ea7bb248a () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5725270b9bc9d5301b4a ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_00afe082fd67061bb0db ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5e7c7f6cd0d8a4a26fdd ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1348 (s_00afe082fd67061bb0db s_d82aaea33246aeac60c6)))
 (let ((?x2271 (s_8db004a9c48f593d69e1 ?x1348 (bvsub (s_5725270b9bc9d5301b4a s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2300 (s_3f9d4b916efcf28b397a ?x2271 s_60a7112e158ea7bb248a)))
 (let (($x1757 (s_3f9d4b916efcf28b397a (s_5e7c7f6cd0d8a4a26fdd s_d82aaea33246aeac60c6) s_60a7112e158ea7bb248a)))
 (xor $x1757 $x2300))))))
(check-sat)
