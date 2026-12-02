; A: assert this.numberOfSets() == \old(this.numberOfSets()) + 1;
; B: assert this.numberOfSets() == \old(this.numberOfSets()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x2410 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x2788 (= ?x2410 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (xor $x2788 $x2788))))
(check-sat)
