; A: assert (m != null) => (this.size() == m.size());
; B: assert (m != null) => this.size() == m.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_9f19300b214ef044b6d1 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x289 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_f5349e96ee857a554d51 s_9f19300b214ef044b6d1))))
 (let (($x1011 (=> (and (distinct (_ bv0 32) s_9f19300b214ef044b6d1) true) $x289)))
 (xor $x1011 $x1011))))
(check-sat)
