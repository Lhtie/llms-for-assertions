; A: assert this.contains(element) && this.size() == \old(this.size()) + 1 && this.numberOfSets() == \old(this.numberOfSets()) + 1 && this.find(element).equals(element);
; B: assert this.contains(element) && this.find(element).equals(element) && this.numberOfSets() == \old(this.numberOfSets()) + 1 && this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_e0f16efd15b26515520f ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_88db046b33c63ed3a3fe ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x613 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1946 (= ?x613 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let ((?x1122 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x1626 (= ?x1122 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x367 (s_3f9d4b916efcf28b397a (s_88db046b33c63ed3a3fe s_d82aaea33246aeac60c6 s_b89776d22c730df59324) s_b89776d22c730df59324)))
 (let (($x267 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x2680 (and (and (and $x267 $x367) $x1626) $x1946)))
 (let (($x500 (and (and (and $x267 $x1946) $x1626) $x367)))
 (xor $x500 $x2680))))))))))
(check-sat)
