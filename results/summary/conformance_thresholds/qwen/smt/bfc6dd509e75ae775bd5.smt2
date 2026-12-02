; A: assert bitIndex >= 0 && !this.get(bitIndex);
; B: assert !this.get(bitIndex);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_498c520f4242898a31d3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2434 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_498c520f4242898a31d3)))
 (let (($x2036 (not $x2434)))
 (let (($x2279 (and (bvsle (_ bv0 32) s_498c520f4242898a31d3) $x2036)))
 (xor $x2279 $x2036)))))
(check-sat)
