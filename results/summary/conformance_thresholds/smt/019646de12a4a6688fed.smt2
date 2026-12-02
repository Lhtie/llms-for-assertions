; A: assert \result => this.size() == \old(this.size()) + 1;
; B: assert (word != null && !\old(this.contains(word))) => this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let ((?x613 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1946 (= ?x613 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1142 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc))))
 (let (($x2317 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x1142) $x1946)))
 (let (($x2682 (=> s_c77e345f5816a540dc5c $x1946)))
 (xor $x2682 $x2317)))))))
(check-sat)
