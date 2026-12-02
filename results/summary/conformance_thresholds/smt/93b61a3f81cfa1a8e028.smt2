; A: assert \old(this.contains(word)) => (this.size() == \old(this.size())) && !\result;
; B: assert \old(this.contains(word)) => (\result == false && this.size() == \old(this.size()));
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
 (let (($x3486 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1577 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x46 (=> $x1577 (and (= s_c77e345f5816a540dc5c false) $x3486))))
 (let (($x3543 (not s_c77e345f5816a540dc5c)))
 (let (($x1772 (and $x3486 $x3543)))
 (let (($x1020 (=> $x1577 $x1772)))
 (xor $x1020 $x46))))))))
(check-sat)
