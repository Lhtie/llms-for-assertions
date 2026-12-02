; A: assert (!\old(this.contains(element)) => (this.contains(element) && this.find(element).equals(element)));
; B: assert (!\old(this.contains(element)) => (this.contains(element) && this.find(element).equals(element) && this.numberOfSets() == \old(this.numberOfSets()) + 1 && this.size() == \old(this.size()) + 1));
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
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x2652 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x432 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let (($x2905 (s_3f9d4b916efcf28b397a (s_88db046b33c63ed3a3fe s_d82aaea33246aeac60c6 s_b89776d22c730df59324) s_b89776d22c730df59324)))
 (let (($x2665 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x1829 (and $x2665 $x2905)))
 (let (($x1513 (and $x1829 (= ?x432 (bvadd (s_e0f16efd15b26515520f s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x1310 (and $x1513 (= ?x2652 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x3022 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x1818 (not $x3022)))
 (let (($x955 (=> $x1818 $x1310)))
 (let (($x3139 (=> $x1818 $x1829)))
 (xor $x3139 $x955)))))))))))))
(check-sat)
