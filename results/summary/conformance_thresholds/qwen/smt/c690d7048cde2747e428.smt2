; A: assert \forall int i; fromIndex <= i && i <= \result; this.get(i);
; B: assert \forall int i; fromIndex <= i && i < \result; this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(assert
 (let (($x1906 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1708 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1155 (bvslt bound_i_0 s_c77e345f5816a540dc5c)) $x1708))))
 ))
 (let (($x375 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1708 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (let (($x1951 (and $x1155 (bvsle bound_i_0 s_c77e345f5816a540dc5c))))
 (=> $x1951 $x1708)))))
 ))
 (xor $x375 $x1906))))
(check-sat)
