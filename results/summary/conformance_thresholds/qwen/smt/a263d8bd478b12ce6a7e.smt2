; A: assert element != null => this.element().equals(element) || this.size() == 1;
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
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_996b942af4040c34ce6c ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1155 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1348 (s_7cba85d4010a3fb269c8 s_d82aaea33246aeac60c6)))
 (let (($x901 (or $x1348 (= ?x1155 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x1545 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x1951 (and (distinct (_ bv0 32) s_b89776d22c730df59324) true)))
 (let (($x2456 (=> $x1951 (and $x1545 $x901))))
 (let (($x1599 (s_3f9d4b916efcf28b397a (s_996b942af4040c34ce6c s_d82aaea33246aeac60c6) s_b89776d22c730df59324)))
 (let (($x936 (=> $x1951 (or $x1599 (= (_ bv1 32) ?x1155)))))
 (xor $x936 $x2456))))))))))
(check-sat)
