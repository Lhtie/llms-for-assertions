; A: assert \forall int i; 0 <= i && i < this.size(); \result[i].equals(this.get(i));
; B: assert \forall int i; 0 <= i && i < \result.length; \result[i].equals(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1572 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2310 (s_3f9d4b916efcf28b397a (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c bound_i_0) (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x650 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x650 (bvslt bound_i_0 (s_aea55fbcfc5f94b11e4e s_c77e345f5816a540dc5c))) $x2310))))
 ))
 (let (($x2408 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2310 (s_3f9d4b916efcf28b397a (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c bound_i_0) (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x650 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x650 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x2310))))
 ))
 (xor $x2408 $x1572))))
(check-sat)
