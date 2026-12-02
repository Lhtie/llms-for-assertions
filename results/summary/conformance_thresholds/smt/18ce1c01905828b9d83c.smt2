; A: assert \old(this.size()) - 2 == this.size();
; B: assert this.size() == \old(this.size()) - 2;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x2314 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x1024 (bvsub ?x2314 (_ bv2 32))))
 (let ((?x180 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3524 (= ?x180 ?x1024)))
 (let (($x2106 (= ?x1024 ?x180)))
 (xor $x2106 $x3524)))))))
(check-sat)
