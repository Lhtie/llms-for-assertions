; A: assert \result => this.size() == \old(this.size()) + 1;
; B: assert (!\old(this.contains(word))) => (this.size() == \old(this.size()) + 1 && \result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(assert
 (let ((?x1269 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1310 (= ?x1269 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2317 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x2923 (=> (not $x2317) (and $x1310 s_c77e345f5816a540dc5c))))
 (let (($x1443 (=> s_c77e345f5816a540dc5c $x1310)))
 (xor $x1443 $x2923)))))))
(check-sat)
