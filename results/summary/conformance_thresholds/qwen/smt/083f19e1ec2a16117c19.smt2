; A: assert !c.isEmpty() => this.size() == c.size() + 1;
; B: assert !c.isEmpty() => this.size() == \old(c.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c335c0f3153ae23735b9 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let ((?x1960 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1284 (s_93ec090e11a138b42046 s_c335c0f3153ae23735b9)))
 (let (($x843 (not $x1284)))
 (let (($x1655 (=> $x843 (= ?x1960 (bvadd (s_6ee662ae1630c7b16a0d s_c335c0f3153ae23735b9) (_ bv1 32))))))
 (let (($x732 (=> $x843 (= ?x1960 (bvadd (s_f5349e96ee857a554d51 s_c335c0f3153ae23735b9) (_ bv1 32))))))
 (xor $x732 $x1655)))))))
(check-sat)
