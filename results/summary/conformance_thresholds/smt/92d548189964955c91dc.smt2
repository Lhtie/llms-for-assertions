; A: assert !\old(this.contains(element)) => this.numberOfSets() == \old(this.numberOfSets()) + 1;
; B: assert (!\old(this.contains(element)) => this.numberOfSets() == \old(this.numberOfSets()) + 1) && (\old(this.contains(element)) => this.numberOfSets() == \old(this.numberOfSets()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let ((?x2236 (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6)))
 (let ((?x820 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x2700 (= ?x820 ?x2236)))
 (let (($x2680 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x2506 (not $x2680)))
 (let (($x243 (=> $x2506 (= ?x820 (bvadd ?x2236 (_ bv1 32))))))
 (let (($x2297 (and $x243 (=> $x2680 $x2700))))
 (xor $x243 $x2297)))))))))
(check-sat)
