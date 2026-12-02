; A: assert this.get(bitIndex) != \old(this.get(bitIndex));
; B: assert this.get(bitIndex) == !\old(this.get(bitIndex));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_498c520f4242898a31d3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x46 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_498c520f4242898a31d3)))
 (let (($x24 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_498c520f4242898a31d3)))
 (let (($x1355 (= $x24 (not $x46))))
 (let (($x44 (and (distinct $x24 $x46) true)))
 (xor $x44 $x1355))))))
(check-sat)
