; A: assert \result;
; B: assert \result;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (xor s_c77e345f5816a540dc5c s_c77e345f5816a540dc5c))
(check-sat)
