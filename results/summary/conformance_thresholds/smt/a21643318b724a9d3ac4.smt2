; A: assert (0 <= index && index <= \old(this.size())) => \forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i)));
; B: assert (0 <= index && index <= \old(this.size())) => ( (\forall int i; index <= i && i < \old(this.size()); this.get(i+1).equals(\old(this.get(i))) ) && this.size() == \old(this.size()) + 1 );
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let ((?x1001 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x487 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x985 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x863 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))) ?x985)))
 (let (($x40 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x40 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x863)))))
 ))
 (let (($x93 (and $x487 (= ?x1001 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let ((?x22 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1379 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) (bvsle s_56d58c19e0e0d67b979a ?x22))))
 (let (($x409 (=> $x1379 $x93)))
 (let (($x1919 (=> $x1379 $x487)))
 (xor $x1919 $x409)))))))))
(check-sat)
