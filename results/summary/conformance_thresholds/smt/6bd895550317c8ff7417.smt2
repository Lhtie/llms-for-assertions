; A: assert (word != null && !\old(this.contains(word))) => this.size() == \old(this.size()) + 2;
; B: assert \result => this.size() == \old(this.size()) + 2;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(assert
 (let ((?x2328 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1944 (= ?x2328 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv2 32)))))
 (let (($x2562 (=> s_c77e345f5816a540dc5c $x1944)))
 (let (($x3013 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc))))
 (let (($x1111 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x3013) $x1944)))
 (xor $x1111 $x2562)))))))
(check-sat)
