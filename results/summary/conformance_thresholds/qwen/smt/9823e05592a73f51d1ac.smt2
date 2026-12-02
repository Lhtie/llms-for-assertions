; A: assert \forall int i; 0 <= i && i <= word.length(); this.startsWith(word.substring(0, i));
; B: assert \forall int len; 0 <= len && len <= word.length(); this.startsWith(word.substring(0, len));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_dc927382f7134f4ef984 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1799 (forall ((bound_len_0 (_ BitVec 32)) )(let (($x24 (s_dc927382f7134f4ef984 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_len_0))))
 (let (($x1517 (and (bvsle (_ bv0 32) bound_len_0) (bvsle bound_len_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1517 $x24))))
 ))
 (let (($x967 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x24 (s_dc927382f7134f4ef984 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x1517 (and (bvsle (_ bv0 32) bound_i_0) (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1517 $x24))))
 ))
 (xor $x967 $x1799))))
(check-sat)
