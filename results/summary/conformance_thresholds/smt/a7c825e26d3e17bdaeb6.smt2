; A: assert \result != null && (\forall int i; 0 <= i && i < \result.toByteArray().length; \result.toByteArray()[i] == \old(bb).get(i));
; B: assert \result != null && (\forall int i; 0 <= i && i < \result.toByteArray().length; \result.toByteArray()[i] == bb.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_ee57da66c6ea103f1b07 () (_ BitVec 32))
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_dae04614289bd6176c70 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1410 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x857 (s_dae04614289bd6176c70 s_c77e345f5816a540dc5c)))
 (let (($x2253 (= (s_8344c62b1d9fe610cebd ?x857 bound_i_0) (s_8db004a9c48f593d69e1 s_ee57da66c6ea103f1b07 bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 (s_aea55fbcfc5f94b11e4e ?x857))) $x2253))))
 ))
 (let (($x2500 (and (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x1410)))
 (xor $x2500 $x2500))))
(check-sat)
