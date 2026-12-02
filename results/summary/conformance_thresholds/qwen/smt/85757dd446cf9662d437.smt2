; A: assert \result && this.peekLast().equals(e);
; B: assert this.getFirst().equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_1b807fe690cfe10547e8 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cb0ff601a1ca57b4a90a ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x2419 (s_3f9d4b916efcf28b397a (s_1b807fe690cfe10547e8 s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x1241 (s_3f9d4b916efcf28b397a (s_cb0ff601a1ca57b4a90a s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x899 (and s_c77e345f5816a540dc5c $x1241)))
 (xor $x899 $x2419)))))
(check-sat)
