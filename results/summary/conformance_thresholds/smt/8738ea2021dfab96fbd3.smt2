; A: assert coll != null => this.equals(coll);
; B: assert (coll != null) => (this.size() == coll.size() && \forall int i; 0 <= i && i < coll.size(); this.get(i).equals(coll.toArray()[i]));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a97ec599ba285889c6ba () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x911 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1416 (s_8344c62b1d9fe610cebd (s_3f1a2453051f56a0050d s_a97ec599ba285889c6ba) bound_i_0)))
 (let (($x2563 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x1416)))
 (let (($x2120 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x2120 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_a97ec599ba285889c6ba))) $x2563)))))
 ))
 (let ((?x2168 (s_f5349e96ee857a554d51 s_a97ec599ba285889c6ba)))
 (let (($x213 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) ?x2168)))
 (let (($x227 (and (distinct (_ bv0 32) s_a97ec599ba285889c6ba) true)))
 (let (($x2253 (=> $x227 (and $x213 $x911))))
 (let (($x2015 (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_a97ec599ba285889c6ba)))
 (let (($x235 (=> $x227 $x2015)))
 (xor $x235 $x2253)))))))))
(check-sat)
