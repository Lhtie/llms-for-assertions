; A: assert (\old(this.isEmpty())) => \result == null;
; B: assert \old(this.isEmpty()) => \result == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x862 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x252 (=> $x862 (= (_ bv0 32) s_c77e345f5816a540dc5c))))
 (xor $x252 $x252))))
(check-sat)
