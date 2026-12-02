; A: assert (list != null) => this.size() == list.size();
; B: assert list == null || this.size() == list.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_1ad34ef85328f3140ef3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x27 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_f5349e96ee857a554d51 s_1ad34ef85328f3140ef3))))
 (let (($x12 (= (_ bv0 32) s_1ad34ef85328f3140ef3)))
 (let (($x1482 (or $x12 $x27)))
 (let (($x95 (=> (and (distinct (_ bv0 32) s_1ad34ef85328f3140ef3) true) $x27)))
 (xor $x95 $x1482))))))
(check-sat)
