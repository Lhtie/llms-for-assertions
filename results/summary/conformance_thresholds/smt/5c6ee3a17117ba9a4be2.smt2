; A: assert \result != null && \forall int i; 0 <= i && i < bytes.length; \result.toByteArray()[i] == bytes[i];
; B: assert \result != null && (\forall int i; 0 <= i && i < bytes.length; \result.toByteArray()[i] == bytes[i]);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_65fbbdfec76ac810187a () (_ BitVec 32))
(declare-fun s_dae04614289bd6176c70 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2772 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x942 (s_8344c62b1d9fe610cebd (s_dae04614289bd6176c70 s_c77e345f5816a540dc5c) bound_i_0)))
 (let (($x241 (= ?x942 (s_8344c62b1d9fe610cebd s_65fbbdfec76ac810187a bound_i_0))))
 (let (($x1243 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1243 (bvslt bound_i_0 (s_aea55fbcfc5f94b11e4e s_65fbbdfec76ac810187a))) $x241)))))
 ))
 (let (($x1471 (and (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x2772)))
 (xor $x1471 $x1471))))
(check-sat)
