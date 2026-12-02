; A: assert this.numberOfSets() == this.size();
; B: assert this.size() == this.numberOfSets();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_40a80cd74eff17fa14b6 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1456 (s_40a80cd74eff17fa14b6 s_d82aaea33246aeac60c6)))
 (let ((?x2923 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1683 (= ?x2923 ?x1456)))
 (let (($x886 (= ?x1456 ?x2923)))
 (xor $x886 $x1683))))))
(check-sat)
