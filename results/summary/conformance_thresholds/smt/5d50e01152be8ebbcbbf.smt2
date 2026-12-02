; A: assert (word != null && \old(this.contains(word))) => this.size() == \old(this.size()) - 1;
; B: assert (word != null && \result) => this.size() == \old(this.size()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x2652 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1339 (= ?x2652 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1107 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) s_c77e345f5816a540dc5c) $x1339)))
 (let (($x1577 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x2541 (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true)))
 (let (($x919 (=> (and $x2541 $x1577) $x1339)))
 (xor $x919 $x1107))))))))
(check-sat)
