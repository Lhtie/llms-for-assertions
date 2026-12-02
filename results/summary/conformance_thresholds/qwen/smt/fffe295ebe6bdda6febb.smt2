; A: assert c != null => \forall int i; 0<=i && i<this.size(); this.get(i).equals(c.toArray()[i]);
; B: assert c != null => \forall int i; 0 <= i && i < \old(c.size()); this.get(i).equals(c.toArray()[i]);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1061 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x597 (s_8344c62b1d9fe610cebd (s_3f1a2453051f56a0050d s_c335c0f3153ae23735b9) bound_i_0)))
 (let (($x825 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x597)))
 (let (($x1509 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1509 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_c335c0f3153ae23735b9))) $x825)))))
 ))
 (let (($x1608 (and (distinct (_ bv0 32) s_c335c0f3153ae23735b9) true)))
 (let (($x564 (=> $x1608 $x1061)))
 (let (($x1906 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x597 (s_8344c62b1d9fe610cebd (s_3f1a2453051f56a0050d s_c335c0f3153ae23735b9) bound_i_0)))
 (let (($x825 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x597)))
 (let (($x1509 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1509 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x825)))))
 ))
 (let (($x732 (=> $x1608 $x1906)))
 (xor $x732 $x564)))))))
(check-sat)
