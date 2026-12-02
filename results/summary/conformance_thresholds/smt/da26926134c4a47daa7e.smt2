; A: assert (fromIndex <= toIndex && fromIndex >= 0) => \forall int i; fromIndex <= i && i < toIndex; this.get(i);
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; fromIndex <= i && i < toIndex; this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x894 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x82 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x958 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x958 (bvslt bound_i_0 s_e2c909dc607494a1c329)) $x82))))
 ))
 (let (($x3083 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x2842 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x1389 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x275 (=> (and (and $x1389 $x2842) $x3083) $x894)))
 (let (($x887 (and $x3083 $x1389)))
 (let (($x2765 (=> $x887 $x894)))
 (xor $x2765 $x275)))))))))
(check-sat)
