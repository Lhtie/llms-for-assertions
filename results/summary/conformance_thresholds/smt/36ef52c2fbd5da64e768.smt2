; A: assert (bitIndex >= 0) => this.get(bitIndex) == value;
; B: assert bitIndex >= 0 => this.get(bitIndex) == value;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_12bb34a7bad84e30b883 () Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_498c520f4242898a31d3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2755 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_498c520f4242898a31d3) s_12bb34a7bad84e30b883)))
 (let (($x1222 (bvsle (_ bv0 32) s_498c520f4242898a31d3)))
 (let (($x643 (=> $x1222 $x2755)))
 (xor $x643 $x643)))))
(check-sat)
