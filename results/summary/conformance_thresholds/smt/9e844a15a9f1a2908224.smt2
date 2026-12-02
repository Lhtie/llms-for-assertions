; A: assert (initialSize >= 0) => this.empty();
; B: assert (initialSize >= 0) => this.size() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_33519b75b404b6189eb7 () (_ BitVec 32))
(declare-fun s_37d5594394a25aeceacc ((_ BitVec 32)) Bool)
(assert
 (let (($x871 (bvsle (_ bv0 32) s_33519b75b404b6189eb7)))
 (let (($x486 (=> $x871 (= (_ bv0 32) (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (let (($x1482 (s_37d5594394a25aeceacc s_d82aaea33246aeac60c6)))
 (let (($x2480 (=> $x871 $x1482)))
 (xor $x2480 $x486))))))
(check-sat)
