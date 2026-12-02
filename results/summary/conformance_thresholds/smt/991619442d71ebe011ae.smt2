; A: assert (!\old(this.isEmpty())) => (\result != null && \result.equals(\old(this.first())));
; B: assert (!\old(this.isEmpty())) => \result.equals(\old(this.first()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e955af973fab4aa56e18 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x2735 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_e955af973fab4aa56e18 s_d82aaea33246aeac60c6))))
 (let (($x1103 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1973 (not $x1103)))
 (let (($x1057 (=> $x1973 $x2735)))
 (let (($x2736 (=> $x1973 (and (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x2735))))
 (xor $x2736 $x1057)))))))
(check-sat)
