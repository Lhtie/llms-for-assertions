; A: assert \result == true;
; B: assert \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x947 (= s_c77e345f5816a540dc5c true)))
 (xor $x947 $x947)))
(check-sat)
