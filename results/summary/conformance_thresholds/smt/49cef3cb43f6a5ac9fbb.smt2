; A: assert (initialSize >= 0) => this.size() == 0;
; B: assert initialSize >= 0 => (this.empty() && this.size() == 0);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_37d5594394a25aeceacc ((_ BitVec 32)) Bool)
(declare-fun s_33519b75b404b6189eb7 () (_ BitVec 32))
(assert
 (let ((?x2290 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x494 (= (_ bv0 32) ?x2290)))
 (let (($x1482 (s_37d5594394a25aeceacc s_d82aaea33246aeac60c6)))
 (let (($x871 (bvsle (_ bv0 32) s_33519b75b404b6189eb7)))
 (let (($x2376 (=> $x871 (and $x1482 $x494))))
 (let (($x10 (=> $x871 $x494)))
 (xor $x10 $x2376))))))))
(check-sat)
