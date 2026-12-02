; A: assert coll != null => this.equals(coll);
; B: assert this.size() == coll.size() && java.util.Arrays.equals(this.toArray(), coll.toArray());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_64ec8d42b11e9087aff9 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a97ec599ba285889c6ba () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cbbadd7a12f4c697a8f6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4416a65a737e554e6576 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_691724a3fa9c8b2c03cc () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x2877 (s_64ec8d42b11e9087aff9 (s_cbbadd7a12f4c697a8f6 (s_4416a65a737e554e6576 s_691724a3fa9c8b2c03cc)) (s_3f1a2453051f56a0050d s_d82aaea33246aeac60c6) (s_3f1a2453051f56a0050d s_a97ec599ba285889c6ba))))
 (let (($x213 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_f5349e96ee857a554d51 s_a97ec599ba285889c6ba))))
 (let (($x131 (and $x213 $x2877)))
 (let (($x2015 (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_a97ec599ba285889c6ba)))
 (let (($x235 (=> (and (distinct (_ bv0 32) s_a97ec599ba285889c6ba) true) $x2015)))
 (xor $x235 $x131)))))))
(check-sat)
