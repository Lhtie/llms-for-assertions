; A: assert (\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets())) && (!\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets()) - 1);
; B: assert (!\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets()) - 1) && (\old(this.inSameSet(element1, element2)) => this.numberOfSets() == \old(this.numberOfSets()));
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
 (let ((?x1946 (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6)))
 (let ((?x3490 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x2652 (= ?x3490 ?x1946)))
 (let (($x2317 (s_0dcd5f3421e747d8fb41 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x1161 (=> $x2317 $x2652)))
 (let (($x2032 (not $x2317)))
 (let (($x1310 (=> $x2032 (= ?x3490 (bvsub ?x1946 (_ bv1 32))))))
 (let (($x2584 (and $x1310 $x1161)))
 (let (($x1377 (and $x1161 $x1310)))
 (xor $x1377 $x2584)))))))))))
(check-sat)
