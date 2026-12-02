; A: assert (\old(this.isEmpty()) => \result == null);
; B: assert this.isEmpty() => \result == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x367 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x252 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1407 (=> $x252 $x367)))
 (let (($x862 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x751 (=> $x862 $x367)))
 (xor $x751 $x1407)))))))
(check-sat)
