; A: assert bitIndex < 0 || !this.get(bitIndex);
; B: assert bitIndex >= 0 && !this.get(bitIndex);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_498c520f4242898a31d3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2113 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_498c520f4242898a31d3))))
 (let (($x304 (bvsle (_ bv0 32) s_498c520f4242898a31d3)))
 (let (($x1745 (and $x304 $x2113)))
 (let (($x1721 (or (bvsgt (_ bv0 32) s_498c520f4242898a31d3) $x2113)))
 (xor $x1721 $x1745))))))
(check-sat)
