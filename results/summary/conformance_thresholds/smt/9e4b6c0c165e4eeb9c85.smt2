; A: assert \forall int i; index < i && i < \old(this.size()); this.get(i - 1).equals(\old(this.get(i)));
; B: assert this.size() == \old(this.size()) - 1 && (\forall int i; index < i && i < \old(this.size()); this.get(i-1).equals(\old(this.get(i)))) && (\forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i))));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x992 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2826 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1526 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x2826)))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 s_56d58c19e0e0d67b979a)) $x1526))))
 ))
 (let (($x131 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2826 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x521 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub bound_i_0 (_ bv1 32))) ?x2826)))
 (let (($x2085 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x2085 $x521)))))
 ))
 (let ((?x2861 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1838 (and (= ?x2861 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))) $x131)))
 (let (($x1270 (and $x1838 $x992)))
 (xor $x131 $x1270)))))))
(check-sat)
