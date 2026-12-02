; A: assert bitIndex >= 0 => this.get(bitIndex) == !\old(this.get(bitIndex));
; B: assert this.get(bitIndex) == !\old(this.get(bitIndex));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_498c520f4242898a31d3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x3382 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_498c520f4242898a31d3)))
 (let (($x2483 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_498c520f4242898a31d3)))
 (let (($x3041 (= $x2483 (not $x3382))))
 (let (($x320 (bvsle (_ bv0 32) s_498c520f4242898a31d3)))
 (let (($x2557 (=> $x320 $x3041)))
 (xor $x2557 $x3041)))))))
(check-sat)
