; A: assert (i >= 0 && i < \old(this.size())) => \forall int j; i < j && j < \old(this.size()) - 1; this.unsafeGet(j).equals(\old(this.unsafeGet(j)));
; B: assert (i >= 0 && i < \old(this.size()) && this.hasIndex(i)) => \forall int j; i < j && j < \old(this.size())-1; this.unsafeGet(j).equals(\old(this.unsafeGet(j)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_1d08344aa714a8c772bc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf37b9788699a6f327ef ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bfc45f37650d62652e16 () (_ BitVec 32))
(declare-fun s_d536047bd05872708bed ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x3426 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x180 (s_3f9d4b916efcf28b397a (s_cf37b9788699a6f327ef s_d82aaea33246aeac60c6 bound_j_0) (s_1d08344aa714a8c772bc s_d82aaea33246aeac60c6 bound_j_0))))
 (let (($x2999 (bvslt bound_j_0 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (=> (and (bvslt s_bfc45f37650d62652e16 bound_j_0) $x2999) $x180))))
 ))
 (let (($x1466 (s_d536047bd05872708bed s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16)))
 (let ((?x3056 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1103 (bvsle (_ bv0 32) s_bfc45f37650d62652e16)))
 (let (($x3454 (and $x1103 (bvslt s_bfc45f37650d62652e16 ?x3056))))
 (let (($x195 (=> (and $x3454 $x1466) $x3426)))
 (let (($x2097 (=> $x3454 $x3426)))
 (xor $x2097 $x195)))))))))
(check-sat)
