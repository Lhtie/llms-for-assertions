; A: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; fromIndex <= i && i < toIndex; !this.get(i));
; B: assert (fromIndex >= 0 && toIndex >= 0 && fromIndex <= toIndex) => (\forall int i; i >= fromIndex && i < toIndex; !this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e2c909dc607494a1c329 () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x242 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x558 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1759 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (=> (and (bvsge bound_i_0 s_6e9d54ee11ad82903332) $x1759) $x558))))
 ))
 (let (($x1246 (bvsle s_6e9d54ee11ad82903332 s_e2c909dc607494a1c329)))
 (let (($x1776 (bvsle (_ bv0 32) s_e2c909dc607494a1c329)))
 (let (($x513 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x793 (and (and $x513 $x1776) $x1246)))
 (let (($x2408 (=> $x793 $x242)))
 (let (($x948 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x558 (not (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1759 (bvslt bound_i_0 s_e2c909dc607494a1c329)))
 (let (($x2727 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x2727 $x1759) $x558)))))
 ))
 (let (($x607 (=> $x793 $x948)))
 (xor $x607 $x2408))))))))))
(check-sat)
