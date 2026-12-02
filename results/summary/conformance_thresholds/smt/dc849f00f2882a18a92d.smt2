; A: assert java.util.Arrays.equals(this.toArray(), c.toArray());
; B: assert this.size() == c.size() && java.util.Arrays.equals(this.toArray(), c.toArray());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_64ec8d42b11e9087aff9 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cbbadd7a12f4c697a8f6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4416a65a737e554e6576 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_691724a3fa9c8b2c03cc () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x100 (s_64ec8d42b11e9087aff9 (s_cbbadd7a12f4c697a8f6 (s_4416a65a737e554e6576 s_691724a3fa9c8b2c03cc)) (s_3f1a2453051f56a0050d s_d82aaea33246aeac60c6) (s_3f1a2453051f56a0050d s_c335c0f3153ae23735b9))))
 (let (($x1284 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_f5349e96ee857a554d51 s_c335c0f3153ae23735b9))))
 (let (($x1283 (and $x1284 $x100)))
 (xor $x100 $x1283)))))
(check-sat)
