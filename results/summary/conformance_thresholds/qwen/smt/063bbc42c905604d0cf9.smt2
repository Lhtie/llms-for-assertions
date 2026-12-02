; A: assert (\old(this.contains(word)) => \result == false && this.size() == \old(this.size())) && (!\old(this.contains(word)) => \result == true && this.size() == \old(this.size()) + 1);
; B: assert (\old(!this.contains(word)) && word != null) => this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let ((?x1799 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1352 (= ?x1799 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1149 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x695 (not $x1149)))
 (let (($x67 (=> (and $x695 (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true)) $x1352)))
 (let ((?x587 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2372 (= ?x1799 ?x587)))
 (let (($x837 (and (=> $x1149 (and (= s_c77e345f5816a540dc5c false) $x2372)) (=> $x695 (and (= s_c77e345f5816a540dc5c true) $x1352)))))
 (xor $x837 $x67))))))))))
(check-sat)
