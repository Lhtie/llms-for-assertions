; A: assert element != null => this.contains(element);
; B: assert element != null => this.contains(element) && (this.isAtFullCapacity() || this.size() == \old(this.size()) + 1);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_7cba85d4010a3fb269c8 ((_ BitVec 32)) Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let ((?x14 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1771 (s_7cba85d4010a3fb269c8 s_d82aaea33246aeac60c6)))
 (let (($x1268 (or $x1771 (= ?x14 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x1872 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x1867 (and (distinct (_ bv0 32) s_b89776d22c730df59324) true)))
 (let (($x1869 (=> $x1867 (and $x1872 $x1268))))
 (let (($x1873 (=> $x1867 $x1872)))
 (xor $x1873 $x1869)))))))))
(check-sat)
