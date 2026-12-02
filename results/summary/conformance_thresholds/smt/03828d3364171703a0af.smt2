; A: assert \result == true;
; B: assert \result;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1298 (= s_c77e345f5816a540dc5c true)))
 (xor $x1298 s_c77e345f5816a540dc5c)))
(check-sat)
