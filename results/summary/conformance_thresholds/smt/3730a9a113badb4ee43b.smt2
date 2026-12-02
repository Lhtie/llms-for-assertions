; A: assert fromIndex >= 0 => (\forall int i; \result < i && i <= fromIndex; !this.get(i));
; B: assert (fromIndex >= 0) => (\forall int i; \result < i && i <= fromIndex; !this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x238 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2144 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1011 (bvsle bound_i_0 s_6e9d54ee11ad82903332)))
 (=> (and (bvslt s_c77e345f5816a540dc5c bound_i_0) $x1011) $x2144))))
 ))
 (let (($x942 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x303 (=> $x942 $x238)))
 (xor $x303 $x303)))))
(check-sat)
