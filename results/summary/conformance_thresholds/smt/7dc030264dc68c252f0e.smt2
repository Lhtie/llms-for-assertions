; A: assert (bitIndex >= 0) => \forall int i; i >= 0 && i != bitIndex; this.get(i) == \old(this.get(i));
; B: assert (bitIndex >= 0) => (\forall int i; i >= 0 && i != bitIndex; this.get(i) == \old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_498c520f4242898a31d3 () (_ BitVec 32))
(assert
 (let (($x857 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2538 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (and (distinct bound_i_0 s_498c520f4242898a31d3) true)) $x2538)))
 ))
 (let (($x1222 (bvsle (_ bv0 32) s_498c520f4242898a31d3)))
 (let (($x185 (=> $x1222 $x857)))
 (xor $x185 $x185)))))
(check-sat)
