; A: assert !\old(this.contains(word)) || \old(this.size()) == this.size();
; B: assert (\old(this.contains(word)) => \result == false && this.size() == \old(this.size()));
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
 (let ((?x2612 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x304 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1358 (= ?x304 ?x2612)))
 (let (($x1352 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1967 (=> $x1352 (and (= s_c77e345f5816a540dc5c false) $x1358))))
 (let (($x772 (not $x1352)))
 (let (($x525 (or $x772 (= ?x2612 ?x304))))
 (xor $x525 $x1967)))))))))
(check-sat)
