; A: assert (element != null) => \result;
; B: assert element != null => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let (($x1460 (and (distinct (_ bv0 32) s_b89776d22c730df59324) true)))
 (let (($x445 (=> $x1460 (= s_c77e345f5816a540dc5c true))))
 (let (($x858 (=> $x1460 s_c77e345f5816a540dc5c)))
 (xor $x858 $x445)))))
(check-sat)
