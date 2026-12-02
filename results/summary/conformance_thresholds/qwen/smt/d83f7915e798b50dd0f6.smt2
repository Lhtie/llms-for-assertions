; A: assert (\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets())) && (!\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets()) - 1);
; B: assert (\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets())) && (!\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets()) - 1);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_0dcd5f3421e747d8fb41 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_6dcd0e2c38b60b6a4bf2 () (_ BitVec 32))
(declare-fun s_4a69ef3c9a3bf6fa1c84 () (_ BitVec 32))
(assert
 (let ((?x2266 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x2256 (s_0dcd5f3421e747d8fb41 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x2154 (not $x2256)))
 (let (($x878 (=> $x2154 (= ?x2266 (bvsub (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x2510 (and (=> $x2256 (= ?x2266 (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6))) $x878)))
 (xor $x2510 $x2510)))))))
(check-sat)
