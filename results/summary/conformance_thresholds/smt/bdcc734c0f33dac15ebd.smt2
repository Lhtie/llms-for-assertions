; A: assert !this.get(\result);
; B: assert this.get(\result) == false;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2247 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c)))
 (let (($x965 (= $x2247 false)))
 (let (($x162 (not $x2247)))
 (xor $x162 $x965)))))
(check-sat)
