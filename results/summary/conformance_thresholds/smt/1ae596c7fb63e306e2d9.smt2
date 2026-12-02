; A: assert this.size() == \result.size();
; B: assert \result.size() == this.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x32 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x31 (s_f5349e96ee857a554d51 s_c77e345f5816a540dc5c)))
 (let (($x17 (= ?x31 ?x32)))
 (let (($x16 (= ?x32 ?x31)))
 (xor $x16 $x17))))))
(check-sat)
