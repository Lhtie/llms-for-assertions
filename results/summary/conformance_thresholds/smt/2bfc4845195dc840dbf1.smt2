; A: assert this.numberOfSets() == \old(this.numberOfSets()) + 1;
; B: assert (!\old(this.contains(element))) => this.numberOfSets() == \old(this.numberOfSets()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let ((?x432 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x681 (= ?x432 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x3022 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x623 (=> (not $x3022) $x681)))
 (xor $x681 $x623))))))
(check-sat)
