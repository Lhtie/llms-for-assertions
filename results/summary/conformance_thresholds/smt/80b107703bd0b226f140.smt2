; A: assert (!\old(this.isEmpty())) => \result.equals(\old(this.getFirst()));
; B: assert !\old(this.isEmpty()) => \old(this.getFirst()).equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_822c8437bb3330518f51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let ((?x73 (s_822c8437bb3330518f51 s_d82aaea33246aeac60c6)))
 (let (($x579 (s_3f9d4b916efcf28b397a ?x73 s_c77e345f5816a540dc5c)))
 (let (($x287 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x3083 (not $x287)))
 (let (($x796 (=> $x3083 $x579)))
 (let (($x684 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x73)))
 (let (($x1683 (=> $x3083 $x684)))
 (xor $x1683 $x796)))))))))
(check-sat)
