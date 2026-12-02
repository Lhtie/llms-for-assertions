; A: assert this.empty();
; B: assert this.empty() && this.size() == 0 && this.getRoot() == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_35b5b9362d32e3427e97 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_37d5594394a25aeceacc ((_ BitVec 32)) Bool)
(assert
 (let (($x1717 (s_37d5594394a25aeceacc s_d82aaea33246aeac60c6)))
 (let (($x819 (and (and $x1717 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) (= (_ bv0 32) (s_35b5b9362d32e3427e97 s_d82aaea33246aeac60c6)))))
 (xor $x1717 $x819))))
(check-sat)
