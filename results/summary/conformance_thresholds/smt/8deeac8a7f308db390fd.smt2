; A: assert \old(this.contains(o)) => this.size() == \old(this.size()) - 2;
; B: assert \old(this.contains(o)) => this.size() == \old(this.size()) - 2;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(assert
 (let ((?x1297 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2021 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1243 (=> $x2021 (= ?x1297 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv2 32))))))
 (xor $x1243 $x1243)))))
(check-sat)
