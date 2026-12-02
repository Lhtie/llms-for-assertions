; A: assert word != null && !\old(this.contains(word)) || \old(this.size()) == this.size();
; B: assert \old(this.contains(word)) => this.size() == \old(this.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(assert
 (let ((?x2040 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x2372 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1411 (= ?x2372 ?x2040)))
 (let (($x772 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x2377 (=> $x772 $x1411)))
 (let (($x1642 (= ?x2040 ?x2372)))
 (let (($x68 (or (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) (not $x772)) $x1642)))
 (xor $x68 $x2377)))))))))
(check-sat)
