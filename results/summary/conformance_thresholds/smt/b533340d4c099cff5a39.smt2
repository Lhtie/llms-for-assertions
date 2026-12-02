; A: assert this.isEmpty() => \result == null;
; B: assert \old(this.isEmpty()) => \result == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x919 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x1377 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x3379 (=> $x1377 $x919)))
 (let (($x1599 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x3022 (=> $x1599 $x919)))
 (xor $x3022 $x3379)))))))
(check-sat)
