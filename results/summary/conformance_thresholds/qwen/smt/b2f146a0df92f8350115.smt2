; A: assert \forall int j; 1 <= j && j <= word.length(); !this.startsWith(word.substring(0, j));
; B: assert \forall int i; 1 <= i && i <= word.length(); !\old(this.startsWith(word.substring(0, i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_64d85d1664339bda68ac ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_75bb4e55b1f5f6b0a49d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_dc927382f7134f4ef984 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1332 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x732 (s_64d85d1664339bda68ac s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x533 (not $x732)))
 (let (($x591 (and (bvsle (_ bv1 32) bound_i_0) (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x591 $x533)))))
 ))
 (let (($x571 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x1284 (s_dc927382f7134f4ef984 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0))))
 (let (($x1085 (not $x1284)))
 (let (($x591 (and (bvsle (_ bv1 32) bound_j_0) (bvsle bound_j_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x591 $x1085)))))
 ))
 (xor $x571 $x1332))))
(check-sat)
