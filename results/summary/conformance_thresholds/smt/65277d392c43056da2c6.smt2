; A: assert \old(this.isEmpty()) => \result == null;
; B: assert this.isEmpty() => \result == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x2508 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x75 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x2877 (=> $x75 $x2508)))
 (let (($x1785 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x2028 (=> $x1785 $x2508)))
 (xor $x2028 $x2877)))))))
(check-sat)
