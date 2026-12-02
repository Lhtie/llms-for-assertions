; A: assert fromIndex >= 0 => \forall int i; fromIndex <= i && i < \result; this.get(i);
; B: assert fromIndex >= 0 && fromIndex < this.size() => \forall int i; fromIndex <= i && i < \result; this.get(i);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6e9d54ee11ad82903332 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1906 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1708 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1155 (bvsle s_6e9d54ee11ad82903332 bound_i_0)))
 (=> (and $x1155 (bvslt bound_i_0 s_c77e345f5816a540dc5c)) $x1708))))
 ))
 (let ((?x920 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x299 (bvsle (_ bv0 32) s_6e9d54ee11ad82903332)))
 (let (($x2562 (=> (and $x299 (bvslt s_6e9d54ee11ad82903332 ?x920)) $x1906)))
 (let (($x829 (=> $x299 $x1906)))
 (xor $x829 $x2562)))))))
(check-sat)
