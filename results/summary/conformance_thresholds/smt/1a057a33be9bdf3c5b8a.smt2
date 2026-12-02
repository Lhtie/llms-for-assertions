; A: assert \forall int i; i > 0 && i <= word.length(); this.contains(word.substring(0, i));
; B: assert \forall int i; i > 0 && i <= word.length(); this.contains(word.substring(0, i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1253 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x36 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x951 (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc))))
 (=> (and (bvslt (_ bv0 32) bound_i_0) $x951) $x36))))
 ))
 (xor $x1253 $x1253)))
(check-sat)
