; A: assert \result && this.peekLast().equals(e);
; B: assert this.getLast().equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_8b5a0e40cc181a51f303 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cb0ff601a1ca57b4a90a ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1284 (s_3f9d4b916efcf28b397a (s_8b5a0e40cc181a51f303 s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x899 (s_3f9d4b916efcf28b397a (s_cb0ff601a1ca57b4a90a s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x1633 (and s_c77e345f5816a540dc5c $x899)))
 (xor $x1633 $x1284)))))
(check-sat)
