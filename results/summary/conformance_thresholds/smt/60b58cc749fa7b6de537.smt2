; A: assert this.search(item) != -1;
; B: assert this.contains(item);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3867654abf3f1cbaa48 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_be4efe4bbc404f12e23a ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x892 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_d3867654abf3f1cbaa48)))
 (let ((?x911 (s_be4efe4bbc404f12e23a s_d82aaea33246aeac60c6 s_d3867654abf3f1cbaa48)))
 (let (($x2120 (and (distinct ?x911 (bvneg (_ bv1 32))) true)))
 (xor $x2120 $x892)))))
(check-sat)
