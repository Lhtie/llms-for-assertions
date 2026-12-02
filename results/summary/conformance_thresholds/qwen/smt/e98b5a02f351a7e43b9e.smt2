; A: assert this.numberOfSets() == \old(this.numberOfSets()) + 1;
; B: assert \old(this.numberOfSets()) + 1 == this.numberOfSets();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x2733 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let ((?x1913 (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6)))
 (let ((?x1235 (bvadd ?x1913 (_ bv1 32))))
 (let (($x1352 (= ?x1235 ?x2733)))
 (let (($x593 (= ?x2733 ?x1235)))
 (xor $x593 $x1352)))))))
(check-sat)
