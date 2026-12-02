; A: assert (\old(this.contains(word)) && word != null) => this.size() == \old(this.size()) - 1;
; B: assert (word != null && \old(this.contains(word))) => this.size() == \old(this.size()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(assert
 (let ((?x2569 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3106 (= ?x2569 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1834 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x2163 (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true)))
 (let (($x2624 (=> (and $x2163 $x1834) $x3106)))
 (let (($x780 (=> (and $x1834 $x2163) $x3106)))
 (xor $x780 $x2624))))))))
(check-sat)
