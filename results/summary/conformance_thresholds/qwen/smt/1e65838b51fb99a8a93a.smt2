; A: assert !this.equals(\result);
; B: assert !this.equals(\old(this));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x190 (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_d82aaea33246aeac60c6)))
 (let (($x2667 (not $x190)))
 (let (($x2395 (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c)))
 (let (($x2155 (not $x2395)))
 (xor $x2155 $x2667))))))
(check-sat)
