; A: assert \old(this.contains(element1)) && \old(this.contains(element2)) && !\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets()) - 1;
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
 (let ((?x1848 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x429 (s_0dcd5f3421e747d8fb41 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x486 (not $x429)))
 (let (($x1432 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x766 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84)))
 (let (($x1235 (=> (and (and $x766 $x1432) $x486) (= ?x1848 (bvsub (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (xor $x1235 $x1235))))))))
(check-sat)
