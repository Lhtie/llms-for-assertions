; A: assert (!\old(this.contains(word)) => this.size() == \old(this.size()) + 1);
; B: assert (\result => this.size() == \old(this.size()) + 1) && (!\result => this.size() == \old(this.size()));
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
 (let ((?x1818 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x681 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x579 (= ?x681 ?x1818)))
 (let (($x3176 (not s_c77e345f5816a540dc5c)))
 (let (($x1645 (and (=> s_c77e345f5816a540dc5c (= ?x681 (bvadd ?x1818 (_ bv1 32)))) (=> $x3176 $x579))))
 (let (($x2017 (= ?x681 (bvadd ?x1818 (_ bv1 32)))))
 (let (($x919 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x3284 (=> (not $x919) $x2017)))
 (xor $x3284 $x1645))))))))))
(check-sat)
