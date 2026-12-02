; A: assert (\result != null) => (!\old(this.isEmpty()));
; B: assert (\result != null) => !\old(this.isEmpty());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x1577 (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6))))
 (let (($x1377 (=> (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x1577)))
 (xor $x1377 $x1377))))
(check-sat)
