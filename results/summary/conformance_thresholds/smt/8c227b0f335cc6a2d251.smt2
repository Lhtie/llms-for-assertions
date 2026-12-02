; A: assert \result.size() == this.size();
; B: assert \result.size() == \old(this.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x31 (s_f5349e96ee857a554d51 s_c77e345f5816a540dc5c)))
 (let (($x10 (= ?x31 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x17 (= ?x31 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))
 (xor $x17 $x10)))))
(check-sat)
