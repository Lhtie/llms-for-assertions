; A: assert !this.isEmpty() => \result.equals(\old(this.getLast()));
; B: assert !\old(this.isEmpty()) => \result.equals(\old(this.getLast()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0ce0c1332a0369ecde18 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x882 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_0ce0c1332a0369ecde18 s_d82aaea33246aeac60c6))))
 (let (($x825 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x882)))
 (let (($x2371 (=> (not (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)) $x882)))
 (xor $x2371 $x825)))))
(check-sat)
