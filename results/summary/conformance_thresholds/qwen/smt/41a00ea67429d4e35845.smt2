; A: assert this.contains(element) && this.numberOfSets() == \old(this.numberOfSets()) + 1 && this.size() == \old(this.size()) + 1;
; B: assert this.contains(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x772 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let ((?x635 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x1848 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x1799 (and $x772 (= ?x1848 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x68 (and $x1799 (= ?x635 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (xor $x68 $x772)))))))
(check-sat)
