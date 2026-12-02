; A: assert \forall int i; 0 <= i && i < coll.size(); this.toArray()[i].equals(coll.toArray()[i]);
; B: assert coll != null => \forall int i; 0 <= i && i < coll.size(); this.toArray()[i].equals(coll.toArray()[i]);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a97ec599ba285889c6ba () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x3286 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1466 (s_8344c62b1d9fe610cebd (s_3f1a2453051f56a0050d s_a97ec599ba285889c6ba) bound_i_0)))
 (let ((?x3005 (s_8344c62b1d9fe610cebd (s_3f1a2453051f56a0050d s_d82aaea33246aeac60c6) bound_i_0)))
 (let (($x2178 (s_3f9d4b916efcf28b397a ?x3005 ?x1466)))
 (let (($x424 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x424 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_a97ec599ba285889c6ba))) $x2178))))))
 ))
 (let (($x3251 (=> (and (distinct (_ bv0 32) s_a97ec599ba285889c6ba) true) $x3286)))
 (xor $x3286 $x3251))))
(check-sat)
