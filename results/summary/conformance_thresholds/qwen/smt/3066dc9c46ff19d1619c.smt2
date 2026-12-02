; A: assert initialSize >= 0 => this.isEmpty();
; B: assert initialSize >= 0 => this.empty();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_37d5594394a25aeceacc ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_33519b75b404b6189eb7 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x19 (s_37d5594394a25aeceacc s_d82aaea33246aeac60c6)))
 (let (($x44 (bvsle (_ bv0 32) s_33519b75b404b6189eb7)))
 (let (($x36 (=> $x44 $x19)))
 (let (($x10 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x20 (=> $x44 $x10)))
 (xor $x20 $x36)))))))
(check-sat)
