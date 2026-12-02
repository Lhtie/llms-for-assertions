; A: assert \forall int i; 0 <= i && i < this.size(); this.get(i).equals(\result[i]);
; B: assert (\result.length == this.size()) && (\forall int i; 0 <= i && i < \result.length; this.get(i).equals(\result[i]));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x100 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1133 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c bound_i_0))))
 (let (($x704 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x704 (bvslt bound_i_0 (s_aea55fbcfc5f94b11e4e s_c77e345f5816a540dc5c))) $x1133))))
 ))
 (let ((?x1703 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x1284 (s_aea55fbcfc5f94b11e4e s_c77e345f5816a540dc5c)))
 (let (($x819 (= ?x1284 ?x1703)))
 (let (($x414 (and $x819 $x100)))
 (let (($x1205 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1133 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c bound_i_0))))
 (let (($x704 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x704 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x1133))))
 ))
 (xor $x1205 $x414))))))))
(check-sat)
