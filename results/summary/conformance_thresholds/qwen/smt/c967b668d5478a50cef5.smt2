; A: assert fromIndex >= 0 => \result <= fromIndex;
; B: assert fromIndex >= -1 => \result <= fromIndex;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x935 (bvsle s_c77e345f5816a540dc5c s_6e9d54ee11ad82903332)))
 (let (($x103 (=> (bvsge s_6e9d54ee11ad82903332 (bvneg (_ bv1 32))) $x935)))
 (let (($x518 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x86 (=> $x518 $x935)))
 (xor $x86 $x103))))))
(check-sat)
