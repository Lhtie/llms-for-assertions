; A: assert (word != null && !\old(this.contains(word))) => this.size() == \old(this.size()) + 1;
; B: assert (word != null && !\old(this.contains(word))) => this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(assert
 (let ((?x2523 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1325 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc))))
 (let (($x152 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x1325) (= ?x2523 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (xor $x152 $x152)))))
(check-sat)
