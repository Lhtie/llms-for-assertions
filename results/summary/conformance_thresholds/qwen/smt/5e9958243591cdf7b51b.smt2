; A: assert index >= 0 && index < this.size() => \forall int i; index < i && i < this.size(); this.get(i).equals(\old(this.get(i)));
; B: assert 0 <= index && index < this.size() => \forall int i; index < i && i < this.size(); this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x749 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x86 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x853 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x853 $x86))))
 ))
 (let ((?x1878 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x56 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x181 (=> (and $x56 (bvslt s_56d58c19e0e0d67b979a ?x1878)) $x749)))
 (xor $x181 $x181))))))
(check-sat)
