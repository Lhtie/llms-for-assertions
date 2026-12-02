; A: assert (i >= 0 && i < \old(this.size())) => \forall int j; 0 <= j && j < i; this.unsafeGet(j).equals(\old(this.unsafeGet(j)));
; B: assert (i >= 0 && i < \old(this.realSize())) => \forall int j; 0 <= j && j < i; this.unsafeGet(j).equals(\old(this.unsafeGet(j)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_1d08344aa714a8c772bc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf37b9788699a6f327ef ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bfc45f37650d62652e16 () (_ BitVec 32))
(declare-fun s_739ab8510a384d273d9b ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2500 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x2755 (s_3f9d4b916efcf28b397a (s_cf37b9788699a6f327ef s_d82aaea33246aeac60c6 bound_j_0) (s_1d08344aa714a8c772bc s_d82aaea33246aeac60c6 bound_j_0))))
 (=> (and (bvsle (_ bv0 32) bound_j_0) (bvslt bound_j_0 s_bfc45f37650d62652e16)) $x2755)))
 ))
 (let ((?x1687 (s_739ab8510a384d273d9b s_d82aaea33246aeac60c6)))
 (let (($x163 (bvsle (_ bv0 32) s_bfc45f37650d62652e16)))
 (let (($x2253 (=> (and $x163 (bvslt s_bfc45f37650d62652e16 ?x1687)) $x2500)))
 (let ((?x1757 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x289 (=> (and $x163 (bvslt s_bfc45f37650d62652e16 ?x1757)) $x2500)))
 (xor $x289 $x2253))))))))
(check-sat)
