; A: assert e != null => \result == true;
; B: assert e != null => \result;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let (($x3300 (and (distinct (_ bv0 32) s_0e232f9a67dcc3a77005) true)))
 (let (($x2171 (=> $x3300 s_c77e345f5816a540dc5c)))
 (let (($x1913 (=> $x3300 (= s_c77e345f5816a540dc5c true))))
 (xor $x1913 $x2171)))))
(check-sat)
