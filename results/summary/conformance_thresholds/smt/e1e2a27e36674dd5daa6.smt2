; A: assert this.peek().equals(\result);
; B: assert this.peek().equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_0e673c4e2294fd98a698 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2236 (s_3f9d4b916efcf28b397a (s_0e673c4e2294fd98a698 s_d82aaea33246aeac60c6) s_c77e345f5816a540dc5c)))
 (xor $x2236 $x2236)))
(check-sat)
