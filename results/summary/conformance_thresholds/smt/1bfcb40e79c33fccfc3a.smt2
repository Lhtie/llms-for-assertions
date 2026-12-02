; A: assert \result;
; B: assert \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1574 (= s_c77e345f5816a540dc5c true)))
 (xor s_c77e345f5816a540dc5c $x1574)))
(check-sat)
