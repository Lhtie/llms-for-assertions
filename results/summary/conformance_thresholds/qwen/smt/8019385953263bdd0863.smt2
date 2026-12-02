; A: assert \result.equals(element);
; B: assert element.equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let (($x190 (s_3f9d4b916efcf28b397a s_b89776d22c730df59324 s_c77e345f5816a540dc5c)))
 (let (($x973 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c s_b89776d22c730df59324)))
 (xor $x973 $x190))))
(check-sat)
