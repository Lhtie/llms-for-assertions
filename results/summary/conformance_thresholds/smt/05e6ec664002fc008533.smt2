; A: assert (!\old(this.contains(word)) => \old(this.size()) == this.size());
; B: assert (!\old(this.contains(word)) => this.size() == \old(this.size()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(assert
 (let ((?x221 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x1695 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2032 (= ?x1695 ?x221)))
 (let (($x3022 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x367 (not $x3022)))
 (let (($x3176 (=> $x367 $x2032)))
 (let (($x2387 (= ?x221 ?x1695)))
 (let (($x432 (=> $x367 $x2387)))
 (xor $x432 $x3176))))))))))
(check-sat)
