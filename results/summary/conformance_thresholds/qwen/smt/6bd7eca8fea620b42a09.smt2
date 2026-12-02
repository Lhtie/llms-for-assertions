; A: assert bitIndex >= 0 => !\old(this.get(bitIndex)) == this.get(bitIndex);
; B: assert bitIndex >= 0 => this.get(bitIndex) != \old(this.get(bitIndex));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_498c520f4242898a31d3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x2559 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_498c520f4242898a31d3)))
 (let (($x339 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_498c520f4242898a31d3)))
 (let (($x1211 (bvsle (_ bv0 32) s_498c520f4242898a31d3)))
 (let (($x1724 (=> $x1211 (and (distinct $x339 $x2559) true))))
 (let (($x2155 (=> $x1211 (= (not $x2559) $x339))))
 (xor $x2155 $x1724)))))))
(check-sat)
