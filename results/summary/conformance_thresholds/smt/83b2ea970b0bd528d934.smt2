; A: assert \old(this.size()) == this.size();
; B: assert this.size() == \old(this.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1683 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x2652 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1269 (= ?x2652 ?x1683)))
 (let (($x1161 (= ?x1683 ?x2652)))
 (xor $x1161 $x1269))))))
(check-sat)
