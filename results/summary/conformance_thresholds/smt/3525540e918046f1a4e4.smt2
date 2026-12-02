; A: assert (!\old(this.isEmpty())) => \result.equals(\old(this.getFirst()));
; B: assert (!\old(this.isEmpty())) => (\result == \old(this.peekFirst()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8e070db9891efd7ffd86 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_822c8437bb3330518f51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1456 (= s_c77e345f5816a540dc5c (s_8e070db9891efd7ffd86 s_d82aaea33246aeac60c6))))
 (let (($x1785 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1599 (not $x1785)))
 (let (($x3041 (=> $x1599 $x1456)))
 (let (($x2028 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_822c8437bb3330518f51 s_d82aaea33246aeac60c6))))
 (let (($x75 (=> $x1599 $x2028)))
 (xor $x75 $x3041))))))))
(check-sat)
