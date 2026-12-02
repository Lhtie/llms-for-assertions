; A: assert !c.isEmpty() => \forall int i; 0 <= i && i < c.size(); this.get(i).equals(c.toArray()[i]);
; B: assert !c.isEmpty() => \forall int i; 0<=i && i<c.size(); this.get(i).equals(c.toArray()[i]);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x980 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1506 (s_8344c62b1d9fe610cebd (s_3f1a2453051f56a0050d s_c335c0f3153ae23735b9) bound_i_0)))
 (let (($x920 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) ?x1506)))
 (let (($x1545 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1545 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_c335c0f3153ae23735b9))) $x920)))))
 ))
 (let (($x1896 (=> (not (s_93ec090e11a138b42046 s_c335c0f3153ae23735b9)) $x980)))
 (xor $x1896 $x1896))))
(check-sat)
