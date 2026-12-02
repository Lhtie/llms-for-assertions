; A: assert (0 <= index && index < this.size()) => \forall int i; index < i && i < \old(this.size()); this.get(i).equals(\old(this.get(i)));
; B: assert (0 <= index && index < this.size()) => (\forall int i; i > index && i < this.size(); this.get(i).equals(\old(this.get(i))));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2078 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2898 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1840 (and (bvsgt bound_i_0 s_56d58c19e0e0d67b979a) (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x1840 $x2898))))
 ))
 (let ((?x1703 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1623 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x978 (and $x1623 (bvslt s_56d58c19e0e0d67b979a ?x1703))))
 (let (($x928 (=> $x978 $x2078)))
 (let (($x514 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2898 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1396 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x1396 $x2898))))
 ))
 (let (($x22 (=> $x978 $x514)))
 (xor $x22 $x928)))))))))
(check-sat)
