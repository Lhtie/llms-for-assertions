; A: assert (list != null) => this.size() == \old(list.size());
; B: assert list != null => this.size() == list.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_1ad34ef85328f3140ef3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x2885 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3488 (= ?x2885 (s_f5349e96ee857a554d51 s_1ad34ef85328f3140ef3))))
 (let (($x2118 (and (distinct (_ bv0 32) s_1ad34ef85328f3140ef3) true)))
 (let (($x1496 (=> $x2118 $x3488)))
 (let (($x3599 (= ?x2885 (s_6ee662ae1630c7b16a0d s_1ad34ef85328f3140ef3))))
 (let (($x2661 (=> $x2118 $x3599)))
 (xor $x2661 $x1496))))))))
(check-sat)
