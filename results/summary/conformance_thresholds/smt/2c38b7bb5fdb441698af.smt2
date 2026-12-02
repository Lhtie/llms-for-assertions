; A: assert (fromIndex >= 0) => \forall int i; i >= fromIndex && i < \result; this.get(i) == true;
; B: assert (fromIndex >= 0) => (\forall int i; i >= fromIndex && i < \result; this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x166 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2834 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x37 (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) (bvslt bound_i_0 s_c77e345f5816a540dc5c))))
 (=> $x37 $x2834))))
 ))
 (let (($x985 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x1159 (=> $x985 $x166)))
 (let (($x2727 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x37 (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) (bvslt bound_i_0 s_c77e345f5816a540dc5c))))
 (=> $x37 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) true))))
 ))
 (let (($x474 (=> $x985 $x2727)))
 (xor $x474 $x1159)))))))
(check-sat)
