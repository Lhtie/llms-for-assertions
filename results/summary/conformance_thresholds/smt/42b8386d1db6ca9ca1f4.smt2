; A: assert this.size() == \old(this.size());
; B: assert \old(this.size()) == this.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x3646 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x367 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2253 (= ?x367 ?x3646)))
 (let (($x3486 (= ?x3646 ?x367)))
 (xor $x3486 $x2253))))))
(check-sat)
