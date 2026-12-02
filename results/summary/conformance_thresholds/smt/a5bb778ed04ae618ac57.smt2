; A: assert (list != null) => this.equals(list);
; B: assert list != null => this.equals(list);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_1ad34ef85328f3140ef3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x189 (s_3f9d4b916efcf28b397a s_d82aaea33246aeac60c6 s_1ad34ef85328f3140ef3)))
 (let (($x2799 (=> (and (distinct (_ bv0 32) s_1ad34ef85328f3140ef3) true) $x189)))
 (xor $x2799 $x2799))))
(check-sat)
