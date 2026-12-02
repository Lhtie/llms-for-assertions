; A: assert (!\old(this.isEmpty())) => \result.equals(\old(this.last()));
; B: assert (!\old(this.isEmpty())) => \result.equals(\old(this.last()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_948384e10758afbbbeb9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x2374 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_948384e10758afbbbeb9 s_d82aaea33246aeac60c6))))
 (let (($x1686 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x2374)))
 (xor $x1686 $x1686))))
(check-sat)
