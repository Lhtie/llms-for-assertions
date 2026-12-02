; A: assert \old(this.contains(word)) => (this.size() == \old(this.size())) && !\result;
; B: assert \old(this.contains(word)) => (!\result && this.size() == \old(this.size()));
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
 (let (($x579 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x3176 (not s_c77e345f5816a540dc5c)))
 (let (($x1577 (and $x3176 $x579)))
 (let (($x919 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x3490 (=> $x919 $x1577)))
 (let (($x3320 (and $x579 $x3176)))
 (let (($x1513 (=> $x919 $x3320)))
 (xor $x1513 $x3490)))))))))
(check-sat)
