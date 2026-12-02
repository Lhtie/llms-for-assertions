; A: assert (!\old(this.empty())) => \result.equals(\old(this.elementAt(0)));
; B: assert (!\old(this.empty())) => \result.equals(\old(this.elementAt(0)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_b5a8490f4283bb2aa8cf ((_ BitVec 32)) Bool)
(assert
 (let (($x1473 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 (_ bv0 32)))))
 (let (($x1065 (=> (not (s_b5a8490f4283bb2aa8cf s_d82aaea33246aeac60c6)) $x1473)))
 (xor $x1065 $x1065))))
(check-sat)
