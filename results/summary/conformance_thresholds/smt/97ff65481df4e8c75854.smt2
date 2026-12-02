; A: assert !this.equals(\result);
; B: assert !this.equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1297 (not (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (xor $x1297 $x1297)))
(check-sat)
