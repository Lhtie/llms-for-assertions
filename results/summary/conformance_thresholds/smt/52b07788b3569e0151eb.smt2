; A: assert (element != null) => \result == true;
; B: assert element != null => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let (($x445 (=> (and (distinct (_ bv0 32) s_b89776d22c730df59324) true) (= s_c77e345f5816a540dc5c true))))
 (xor $x445 $x445)))
(check-sat)
