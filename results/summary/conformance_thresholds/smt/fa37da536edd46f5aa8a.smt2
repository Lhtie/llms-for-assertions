; A: assert (list != null) => this.size() == \old(list.size());
; B: assert (list != null) => this.size() == list.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_1ad34ef85328f3140ef3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1499 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x27 (= ?x1499 (s_f5349e96ee857a554d51 s_1ad34ef85328f3140ef3))))
 (let (($x494 (and (distinct (_ bv0 32) s_1ad34ef85328f3140ef3) true)))
 (let (($x95 (=> $x494 $x27)))
 (let (($x396 (= ?x1499 (s_6ee662ae1630c7b16a0d s_1ad34ef85328f3140ef3))))
 (let (($x9 (=> $x494 $x396)))
 (xor $x9 $x95))))))))
(check-sat)
