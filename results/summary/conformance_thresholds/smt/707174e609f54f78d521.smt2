; A: assert \result.length == this.size() + 1 && \forall int i; 0 <= i && i < this.size(); this.get(i).equals(\result[i+1]);
; B: assert \forall int i; 0 <= i && i < this.size() - 1; this.get(i).equals(\result[i + 1]);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_aea55fbcfc5f94b11e4e ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x3139 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x123 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1874 (s_3f9d4b916efcf28b397a ?x123 (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c (bvadd bound_i_0 (_ bv1 32))))))
 (let (($x1986 (bvslt bound_i_0 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2383 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x2383 $x1986) $x1874))))))
 ))
 (let (($x2741 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x123 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1874 (s_3f9d4b916efcf28b397a ?x123 (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c (bvadd bound_i_0 (_ bv1 32))))))
 (let (($x2383 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x2383 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x1874)))))
 ))
 (let ((?x1901 (s_aea55fbcfc5f94b11e4e s_c77e345f5816a540dc5c)))
 (let (($x1725 (and (= ?x1901 (bvadd (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32))) $x2741)))
 (xor $x1725 $x3139))))))
(check-sat)
