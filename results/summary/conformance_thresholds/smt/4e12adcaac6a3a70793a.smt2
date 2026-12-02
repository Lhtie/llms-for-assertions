; A: assert (index >= 0 && index < this.size()) => \forall int i; i > index && i < this.size(); this.elementAt(i).equals(\old(this.elementAt(i)));
; B: assert (index >= 0 && index < this.size()) => \forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x3452 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1599 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x2038 (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x2038 $x1599))))
 ))
 (let ((?x1859 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2409 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1773 (and $x2409 (bvslt s_56d58c19e0e0d67b979a ?x1859))))
 (let (($x2269 (=> $x1773 $x3452)))
 (let (($x2706 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2885 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 bound_i_0) (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x2038 (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x2038 $x2885))))
 ))
 (let (($x1185 (=> $x1773 $x2706)))
 (xor $x1185 $x2269)))))))))
(check-sat)
