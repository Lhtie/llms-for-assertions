; A: assert this.size() == list.size() && (\forall int i; 0 <= i && i < list.size(); this.get(i).equals(list.get(i)));
; B: assert this.size() == list.size() && \forall int i; 0 <= i && i < list.size(); this.get(i).equals(list.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_1ad34ef85328f3140ef3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1523 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x928 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_8db004a9c48f593d69e1 s_1ad34ef85328f3140ef3 bound_i_0))))
 (let (($x1110 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1110 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_1ad34ef85328f3140ef3))) $x928))))
 ))
 (let ((?x1104 (s_f5349e96ee857a554d51 s_1ad34ef85328f3140ef3)))
 (let (($x2081 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) ?x1104)))
 (let (($x655 (and $x2081 $x1523)))
 (xor $x655 $x655))))))
(check-sat)
