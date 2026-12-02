; A: assert (i >= 0 && i < \old(this.size())) => \forall int j; i < j && j < \old(this.size()) - 1; this.unsafeGet(j).equals(\old(this.unsafeGet(j)));
; B: assert (i >= 0 && i < \old(this.size())) => \forall int j; i < j && j <= \old(this.size()) - 2; this.unsafeGet(j).equals(\old(this.unsafeGet(j)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_1d08344aa714a8c772bc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf37b9788699a6f327ef ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bfc45f37650d62652e16 () (_ BitVec 32))
(assert
 (let (($x2372 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x180 (s_3f9d4b916efcf28b397a (s_cf37b9788699a6f327ef s_d82aaea33246aeac60c6 bound_j_0) (s_1d08344aa714a8c772bc s_d82aaea33246aeac60c6 bound_j_0))))
 (let (($x137 (bvsle bound_j_0 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv2 32)))))
 (let (($x1785 (bvslt s_bfc45f37650d62652e16 bound_j_0)))
 (=> (and $x1785 $x137) $x180)))))
 ))
 (let ((?x3056 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1103 (bvsle (_ bv0 32) s_bfc45f37650d62652e16)))
 (let (($x3454 (and $x1103 (bvslt s_bfc45f37650d62652e16 ?x3056))))
 (let (($x510 (=> $x3454 $x2372)))
 (let (($x3041 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x180 (s_3f9d4b916efcf28b397a (s_cf37b9788699a6f327ef s_d82aaea33246aeac60c6 bound_j_0) (s_1d08344aa714a8c772bc s_d82aaea33246aeac60c6 bound_j_0))))
 (let (($x1599 (bvslt bound_j_0 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1785 (bvslt s_bfc45f37650d62652e16 bound_j_0)))
 (=> (and $x1785 $x1599) $x180)))))
 ))
 (let (($x1935 (=> $x3454 $x3041)))
 (xor $x1935 $x510)))))))))
(check-sat)
