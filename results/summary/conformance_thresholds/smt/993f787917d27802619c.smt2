; A: assert (\old(this.contains(word)) => (\result && this.size() == \old(this.size()) - 1)) && (!\old(this.contains(word)) => (!\result && this.size() == \old(this.size())));
; B: assert \old(this.contains(word)) => this.size() == \old(this.size()) - 1;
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
 (let ((?x3496 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x820 (= ?x3496 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x801 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x674 (=> $x801 $x820)))
 (let (($x1803 (and (not s_c77e345f5816a540dc5c) (= ?x3496 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (let (($x2616 (not $x801)))
 (let (($x1569 (and (=> $x801 (and s_c77e345f5816a540dc5c $x820)) (=> $x2616 $x1803))))
 (xor $x1569 $x674)))))))))
(check-sat)
