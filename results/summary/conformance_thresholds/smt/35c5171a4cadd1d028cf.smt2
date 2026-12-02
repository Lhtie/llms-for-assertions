; A: assert (\old(this.hasIndex(i))) => \result.equals(\old(this.unsafeGet(i)));
; B: assert (i >= 0 && i < this.size() && this.hasIndex(i)) => \result == \old(this.unsafeGet(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_1d08344aa714a8c772bc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bfc45f37650d62652e16 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d536047bd05872708bed ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1dae7442a2c056210b3 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x1250 (s_1d08344aa714a8c772bc s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16)))
 (let (($x2508 (= s_c77e345f5816a540dc5c ?x1250)))
 (let (($x2371 (s_d536047bd05872708bed s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16)))
 (let ((?x1531 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1103 (bvsle (_ bv0 32) s_bfc45f37650d62652e16)))
 (let (($x2372 (=> (and (and $x1103 (bvslt s_bfc45f37650d62652e16 ?x1531)) $x2371) $x2508)))
 (let (($x270 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x1250)))
 (let (($x2749 (s_c1dae7442a2c056210b3 s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16)))
 (let (($x2730 (=> $x2749 $x270)))
 (xor $x2730 $x2372)))))))))))
(check-sat)
