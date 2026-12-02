; A: assert this != \result;
; B: assert \result != this;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x1147 (and (distinct s_c77e345f5816a540dc5c s_d82aaea33246aeac60c6) true)))
 (let (($x561 (and (distinct s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c) true)))
 (xor $x561 $x1147))))
(check-sat)
