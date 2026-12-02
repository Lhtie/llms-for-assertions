; A: assert this.length() == 0;
; B: assert this.length() == 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x1851 (s_cf68216e5a21759128e9 s_d82aaea33246aeac60c6)))
 (let (($x2285 (= (_ bv0 32) ?x1851)))
 (xor $x2285 $x2285))))
(check-sat)
