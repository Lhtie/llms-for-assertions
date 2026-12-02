; A: assert (!\old(this.contains(e))) => this.size() == \old(this.size());
; B: assert \result => this.size() == \old(this.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let (($x994 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1944 (=> s_c77e345f5816a540dc5c $x994)))
 (let (($x2942 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x255 (=> (not $x2942) $x994)))
 (xor $x255 $x1944))))))
(check-sat)
