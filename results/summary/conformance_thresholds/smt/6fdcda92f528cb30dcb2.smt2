; A: assert !\result.equals(this);
; B: assert !this.equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x3187 (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c)))
 (let (($x2741 (not $x3187)))
 (let (($x1247 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c s_d82aaea33246aeac60c6)))
 (let (($x2016 (not $x1247)))
 (xor $x2016 $x2741))))))
(check-sat)
