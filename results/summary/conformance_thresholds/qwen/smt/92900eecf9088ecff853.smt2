; A: assert (\result == null) == this.isEmpty();
; B: assert (\result == null) == \old(this.isEmpty());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x923 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1867 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x1688 (= $x1867 $x923)))
 (let (($x1799 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1972 (= $x1867 $x1799)))
 (xor $x1972 $x1688)))))))
(check-sat)
