; A: assert \old(this.isEmpty()) || !this.getLast().equals(e);
; B: assert (!\old(this.isEmpty())) => (!this.getLast().equals(e));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_8b5a0e40cc181a51f303 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x239 (s_3f9d4b916efcf28b397a (s_8b5a0e40cc181a51f303 s_d82aaea33246aeac60c6) s_0e232f9a67dcc3a77005)))
 (let (($x579 (not $x239)))
 (let (($x2741 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x579)))
 (let (($x1514 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1096 (or $x1514 $x579)))
 (xor $x1096 $x2741)))))))
(check-sat)
