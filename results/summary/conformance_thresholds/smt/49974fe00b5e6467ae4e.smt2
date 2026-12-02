; A: assert this.empty();
; B: assert this.empty() && this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_37d5594394a25aeceacc ((_ BitVec 32)) Bool)
(assert
 (let (($x342 (s_37d5594394a25aeceacc s_d82aaea33246aeac60c6)))
 (let (($x262 (and $x342 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (xor $x342 $x262))))
(check-sat)
