; A: assert (word != null && \old(this.contains(word))) => this.size() == \old(this.size()) - 1;
; B: assert (\old(this.contains(word)) => (\result && this.size() == \old(this.size()) - 1)) && (!\old(this.contains(word)) => (!\result && this.size() == \old(this.size())));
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
 (let ((?x166 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x2569 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3164 (and (not s_c77e345f5816a540dc5c) (= ?x2569 ?x166))))
 (let (($x1834 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1301 (not $x1834)))
 (let (($x2303 (and (=> $x1834 (and s_c77e345f5816a540dc5c (= ?x2569 (bvsub ?x166 (_ bv1 32))))) (=> $x1301 $x3164))))
 (let (($x3106 (= ?x2569 (bvsub ?x166 (_ bv1 32)))))
 (let (($x2624 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x1834) $x3106)))
 (xor $x2624 $x2303))))))))))
(check-sat)
