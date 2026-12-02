; A: assert (word != null && \result) => this.size() == \old(this.size()) - 1;
; B: assert (word != null && \old(this.contains(word))) => (this.size() == \old(this.size()) - 1 && \result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(assert
 (let ((?x1695 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2429 (= ?x1695 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x3022 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x3101 (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true)))
 (let (($x919 (=> (and $x3101 $x3022) (and $x2429 s_c77e345f5816a540dc5c))))
 (let (($x3033 (=> (and $x3101 s_c77e345f5816a540dc5c) $x2429)))
 (xor $x3033 $x919))))))))
(check-sat)
