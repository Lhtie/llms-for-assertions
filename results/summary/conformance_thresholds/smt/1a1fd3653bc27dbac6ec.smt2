; A: assert this.contains(element);
; B: assert this.contains(element) && this.size() == \old(this.size()) + 1 && this.numberOfSets() == \old(this.numberOfSets()) + 1 && this.find(element).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_88db046b33c63ed3a3fe ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x2697 (s_3f9d4b916efcf28b397a (s_88db046b33c63ed3a3fe s_d82aaea33246aeac60c6 s_b89776d22c730df59324) s_b89776d22c730df59324)))
 (let ((?x1626 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let ((?x3078 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1612 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x41 (and $x1612 (= ?x3078 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x367 (and $x41 (= ?x1626 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x613 (and $x367 $x2697)))
 (xor $x1612 $x613)))))))))
(check-sat)
