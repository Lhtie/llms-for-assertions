; A: assert coll != null => \forall int i; 0 <= i && i < this.size(); this.get(i).equals(\old(coll.toArray())[i]);
; B: assert (\old(coll) != null) => (\forall int i; 0 <= i && i < this.size(); this.get(i).equals(\old(coll.toArray())[i]));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_1c0c279dd106aafbb768 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a97ec599ba285889c6ba () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x369 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1395 (s_8344c62b1d9fe610cebd (s_1c0c279dd106aafbb768 s_a97ec599ba285889c6ba) bound_i_0)))
 (let (($x579 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x1395)))
 (let (($x1382 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1382 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x579)))))
 ))
 (let (($x1627 (=> (and (distinct (_ bv0 32) s_a97ec599ba285889c6ba) true) $x369)))
 (xor $x1627 $x1627))))
(check-sat)
