; A: assert coll != null && \forall int i; 0 <= i && i < this.size(); this.get(i).equals(coll.toArray()[i]);
; B: assert \forall int i; 0 <= i && i < this.size(); this.get(i).equals(coll.toArray()[i]);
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
 (let (($x1906 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1090 (s_8344c62b1d9fe610cebd (s_3f1a2453051f56a0050d s_a97ec599ba285889c6ba) bound_i_0)))
 (let (($x11 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x1090)))
 (let (($x1014 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1014 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x11)))))
 ))
 (let (($x771 (and (and (distinct (_ bv0 32) s_a97ec599ba285889c6ba) true) $x1906)))
 (xor $x771 $x1906))))
(check-sat)
