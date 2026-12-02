; A: assert list != null => \forall int i; 0 <= i && i < this.size(); this.get(i).equals(\old(list.get(i)));
; B: assert list != null => \forall int i; 0 <= i && i < this.size(); this.get(i).equals(list.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_1ad34ef85328f3140ef3 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x196 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2302 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x2376 (s_3f9d4b916efcf28b397a ?x2302 (s_8db004a9c48f593d69e1 s_1ad34ef85328f3140ef3 bound_i_0))))
 (let (($x1300 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x90 (and $x1300 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x90 $x2376))))))
 ))
 (let (($x494 (and (distinct (_ bv0 32) s_1ad34ef85328f3140ef3) true)))
 (let (($x2378 (=> $x494 $x196)))
 (let (($x871 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2302 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x2290 (s_3f9d4b916efcf28b397a ?x2302 (s_d3213d7059bb37055bdf s_1ad34ef85328f3140ef3 bound_i_0))))
 (let (($x1300 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x90 (and $x1300 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x90 $x2290))))))
 ))
 (let (($x396 (=> $x494 $x871)))
 (xor $x396 $x2378)))))))
(check-sat)
