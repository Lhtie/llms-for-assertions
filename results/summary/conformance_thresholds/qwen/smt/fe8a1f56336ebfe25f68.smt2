; A: assert this.size() == \old(this.size()) + 1;
; B: assert \old(this.size()) + 1 == this.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1848 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x429 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x1149 (bvadd ?x429 (_ bv1 32))))
 (let (($x1968 (= ?x1149 ?x1848)))
 (let (($x967 (= ?x1848 ?x1149)))
 (xor $x967 $x1968)))))))
(check-sat)
