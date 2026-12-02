; A: assert !this.isEmpty() => \result.equals(\old(this.getFirst()));
; B: assert !this.isEmpty() => \result.equals(\old(this.getFirst()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_822c8437bb3330518f51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x982 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_822c8437bb3330518f51 s_d82aaea33246aeac60c6))))
 (let (($x2333 (=> (not (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)) $x982)))
 (xor $x2333 $x2333))))
(check-sat)
