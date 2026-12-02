; A: assert !\old(this.contains(word)) => \result && this.size() == \old(this.size()) + 1;
; B: assert !\old(this.contains(word)) => this.size() == \old(this.size()) + 1;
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
 (let ((?x187 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2186 (= ?x187 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x49 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x429 (not $x49)))
 (let (($x2490 (=> $x429 $x2186)))
 (let (($x1639 (=> $x429 (and s_c77e345f5816a540dc5c $x2186))))
 (xor $x1639 $x2490))))))))
(check-sat)
