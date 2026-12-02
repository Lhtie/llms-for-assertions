; A: assert (index >= 0 && index < \old(this.size())) => \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i)));
; B: assert (0 <= index && index <= \old(this.size()) - 1) => \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x369 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1519 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 s_56d58c19e0e0d67b979a)) $x1519)))
 ))
 (let (($x1317 (bvsle s_56d58c19e0e0d67b979a (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x37 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2111 (=> (and $x37 $x1317) $x369)))
 (let ((?x1011 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x231 (=> (and $x37 (bvslt s_56d58c19e0e0d67b979a ?x1011)) $x369)))
 (xor $x231 $x2111))))))))
(check-sat)
