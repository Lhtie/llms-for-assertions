; A: assert (0 <= index && index <= \old(this.size())) => ((\forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i)))) && this.size() == \old(this.size()) + 1);
; B: assert (index >= 0 && index <= \old(this.size())) => \forall int i; index <= i && i < \old(this.size()); this.get(i + 1).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x529 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1014 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1572 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x1014)))
 (let (($x235 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x235 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x1572)))))
 ))
 (let ((?x650 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1204 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) (bvsle s_56d58c19e0e0d67b979a ?x650))))
 (let (($x265 (=> $x1204 $x529)))
 (let (($x1093 (and $x529 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (bvadd ?x650 (_ bv1 32))))))
 (let (($x1085 (=> $x1204 $x1093)))
 (xor $x1085 $x265))))))))
(check-sat)
