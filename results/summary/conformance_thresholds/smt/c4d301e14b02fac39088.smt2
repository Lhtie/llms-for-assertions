; A: assert (!\old(this.contains(element))) => this.numberOfSets() == \old(this.numberOfSets()) + 1;
; B: assert this.numberOfSets() == \old(this.numberOfSets()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let ((?x820 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x1076 (= ?x820 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2680 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x243 (=> (not $x2680) $x1076)))
 (xor $x243 $x1076))))))
(check-sat)
