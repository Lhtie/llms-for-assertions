; A: assert (fromIndex >= 0) => (\result == -1 || \result >= fromIndex);
; B: assert fromIndex >= 0 => (\result == -1 || \result >= fromIndex);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x2755 (or (= s_c77e345f5816a540dc5c (bvneg (_ bv1 32))) (bvsge s_c77e345f5816a540dc5c s_6e9d54ee11ad82903332))))
 (let (($x985 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x558 (=> $x985 $x2755)))
 (xor $x558 $x558)))))
(check-sat)
