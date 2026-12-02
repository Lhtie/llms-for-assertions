; A: assert a != null && \result != null;
; B: assert a != null => \result != null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_a511d2f41bb6eea3345d () (_ BitVec 32))
(assert
 (let (($x377 (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true)))
 (let (($x375 (and (distinct (_ bv0 32) s_a511d2f41bb6eea3345d) true)))
 (let (($x129 (=> $x375 $x377)))
 (let (($x320 (and $x375 $x377)))
 (xor $x320 $x129))))))
(check-sat)
