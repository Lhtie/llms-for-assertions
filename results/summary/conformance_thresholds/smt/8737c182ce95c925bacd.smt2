; A: assert \result == null || \result.equals(\old(this.first()));
; B: assert (\result != null) => \result.equals(\old(this.first()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e955af973fab4aa56e18 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x980 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_e955af973fab4aa56e18 s_d82aaea33246aeac60c6))))
 (let (($x1168 (=> (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x980)))
 (let (($x1310 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x1269 (or $x1310 $x980)))
 (xor $x1269 $x1168))))))
(check-sat)
