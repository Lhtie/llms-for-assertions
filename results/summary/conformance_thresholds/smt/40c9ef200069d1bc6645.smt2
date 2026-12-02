; A: assert \result != null && \forall int i; 0 <= i && i < \result.toLongArray().length; \result.toLongArray()[i] == longs[i];
; B: assert \result != null && (\forall int i; 0 <= i && i < \result.toLongArray().length; \result.toLongArray()[i] == longs[i]);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_34b43cfbdcd0cd30d9ec () (_ BitVec 32))
(declare-fun s_40684a92fbd613871895 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x137 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x495 (s_40684a92fbd613871895 s_c77e345f5816a540dc5c)))
 (let (($x2902 (= (s_8344c62b1d9fe610cebd ?x495 bound_i_0) (s_8344c62b1d9fe610cebd s_34b43cfbdcd0cd30d9ec bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 (s_aea55fbcfc5f94b11e4e ?x495))) $x2902))))
 ))
 (let (($x2204 (and (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x137)))
 (xor $x2204 $x2204))))
(check-sat)
