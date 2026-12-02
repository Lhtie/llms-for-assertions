; A: assert this.numberOfSets() == \old(this.numberOfSets());
; B: assert \old(this.numberOfSets()) == this.numberOfSets();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x2732 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let ((?x1098 (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6)))
 (let (($x2682 (= ?x1098 ?x2732)))
 (let (($x2045 (= ?x2732 ?x1098)))
 (xor $x2045 $x2682))))))
(check-sat)
