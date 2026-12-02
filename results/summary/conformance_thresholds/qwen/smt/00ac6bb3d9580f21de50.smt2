; A: assert !\old(this.contains(element)) => (this.contains(element) && this.inSameSet(element, element) && this.numberOfSets() == \old(this.numberOfSets()) + 1);
; B: assert !\old(this.contains(element)) => this.inSameSet(element, element) && this.numberOfSets() == \old(this.numberOfSets()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_80607d3bfd810cbb0a02 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x1235 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x254 (= ?x1235 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2449 (s_80607d3bfd810cbb0a02 s_d82aaea33246aeac60c6 s_b89776d22c730df59324 s_b89776d22c730df59324)))
 (let (($x2372 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x1149 (not $x2372)))
 (let (($x2375 (=> $x1149 (and $x2449 $x254))))
 (let (($x1352 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x2708 (=> $x1149 (and (and $x1352 $x2449) $x254))))
 (xor $x2708 $x2375))))))))))
(check-sat)
