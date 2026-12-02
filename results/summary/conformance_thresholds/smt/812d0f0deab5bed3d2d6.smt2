; A: assert e != null => \result;
; B: assert e != null => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let (($x2558 (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true)))
 (let (($x928 (=> $x2558 (= s_c77e345f5816a540dc5c true))))
 (let (($x42 (=> $x2558 s_c77e345f5816a540dc5c)))
 (xor $x42 $x928)))))
(check-sat)
