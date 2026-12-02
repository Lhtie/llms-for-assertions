; A: assert this.contains(word) && (\forall int i; i > 0 && i < word.length(); this.contains(word.substring(0, i)));
; B: assert \result => (this.contains(word) && \forall int i; 0 < i && i < word.length(); this.contains(word.substring(0, i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x3022 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2045 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x1577 (and (bvslt (_ bv0 32) bound_i_0) (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1577 $x2045))))
 ))
 (let (($x1612 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x3033 (and $x1612 $x3022)))
 (let (($x567 (=> s_c77e345f5816a540dc5c $x3033)))
 (xor $x3033 $x567))))))
(check-sat)
