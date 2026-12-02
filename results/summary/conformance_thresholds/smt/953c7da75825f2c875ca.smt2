; A: assert (\old(this.size()) > 0) => (!this.peekLast().equals(e));
; B: assert \old(this.isEmpty()) || !this.getLast().equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_8b5a0e40cc181a51f303 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_cb0ff601a1ca57b4a90a ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x239 (s_3f9d4b916efcf28b397a (s_8b5a0e40cc181a51f303 s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x1096 (or (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6) (not $x239))))
 (let (($x3110 (s_3f9d4b916efcf28b397a (s_cb0ff601a1ca57b4a90a s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x3185 (not $x3110)))
 (let (($x180 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x3185)))
 (xor $x180 $x1096)))))))
(check-sat)
