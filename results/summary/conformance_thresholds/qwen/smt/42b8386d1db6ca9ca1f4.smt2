; A: assert \old(this.size()) == this.size();
; B: assert this.size() == \old(this.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1466 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x635 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2761 (= ?x635 ?x1466)))
 (let (($x1091 (= ?x1466 ?x635)))
 (xor $x1091 $x2761))))))
(check-sat)
