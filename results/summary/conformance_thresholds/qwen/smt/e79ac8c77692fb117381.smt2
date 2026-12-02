; A: assert !\old(this.contains(word)) => this.size() == \old(this.size()) + 1;
; B: assert (\old(this.contains(word)) => \result == false && this.size() == \old(this.size())) && (!\old(this.contains(word)) => \result == true && this.size() == \old(this.size()) + 1);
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
 (let ((?x2372 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1296 (= ?x2372 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x772 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1848 (not $x772)))
 (let ((?x2040 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1411 (= ?x2372 ?x2040)))
 (let (($x2408 (and (=> $x772 (and (= s_c77e345f5816a540dc5c false) $x1411)) (=> $x1848 (and (= s_c77e345f5816a540dc5c true) $x1296)))))
 (let (($x782 (=> $x1848 $x1296)))
 (xor $x782 $x2408))))))))))
(check-sat)
