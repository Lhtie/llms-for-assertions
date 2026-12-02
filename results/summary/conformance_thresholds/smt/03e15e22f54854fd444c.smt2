; A: assert (\old(this.contains(element1)) && \old(this.contains(element2))) => this.numberOfSets() == \old(this.numberOfSets()) - 1;
; B: assert (\old(this.contains(element1)) && \old(this.contains(element2)) && !\old(this.inSameSet(element1, element2))) => this.numberOfSets() == \old(this.numberOfSets()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_0dcd5f3421e747d8fb41 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_6dcd0e2c38b60b6a4bf2 () (_ BitVec 32))
(declare-fun s_4a69ef3c9a3bf6fa1c84 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x2652 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x1020 (= ?x2652 (bvsub (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1772 (s_0dcd5f3421e747d8fb41 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x3301 (not $x1772)))
 (let (($x2317 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x1513 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84)))
 (let (($x2301 (and $x1513 $x2317)))
 (let (($x2680 (=> (and $x2301 $x3301) $x1020)))
 (let (($x500 (=> $x2301 $x1020)))
 (xor $x500 $x2680)))))))))))
(check-sat)
