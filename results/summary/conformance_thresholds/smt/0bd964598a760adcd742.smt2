; A: assert (fromIndex >= 0) => (\forall int i; i >= fromIndex && i < \result; this.get(i));
; B: assert (fromIndex >= 0) => (\forall int i; fromIndex <= i && i < \result; this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1238 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2834 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1222 (bvslt bound_i_0 s_c77e345f5816a540dc5c)))
 (let (($x573 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x573 $x1222) $x2834)))))
 ))
 (let (($x985 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x162 (=> $x985 $x1238)))
 (let (($x166 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2834 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1222 (bvslt bound_i_0 s_c77e345f5816a540dc5c)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x1222) $x2834))))
 ))
 (let (($x1159 (=> $x985 $x166)))
 (xor $x1159 $x162)))))))
(check-sat)
