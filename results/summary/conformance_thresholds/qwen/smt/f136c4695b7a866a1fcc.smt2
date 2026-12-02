; A: assert this.numberOfSets() == \old(this.numberOfSets()) + 1;
; B: assert \old(this.numberOfSets()) + 1 == this.numberOfSets();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1829 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let ((?x2655 (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6)))
 (let ((?x448 (bvadd ?x2655 (_ bv1 32))))
 (let (($x420 (= ?x448 ?x1829)))
 (let (($x2179 (= ?x1829 ?x448)))
 (xor $x2179 $x420)))))))
(check-sat)
