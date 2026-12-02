; A: assert \forall int j; 1 <= j && j < word.length(); !this.contains(word.substring(0, j));
; B: assert \forall int i; 1 <= i && i <= word.length(); !\old(this.startsWith(word.substring(0, i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_64d85d1664339bda68ac ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_75bb4e55b1f5f6b0a49d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x923 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x782 (s_64d85d1664339bda68ac s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x423 (not $x782)))
 (let (($x833 (bvsle (_ bv1 32) bound_i_0)))
 (let (($x973 (and $x833 (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x973 $x423))))))
 ))
 (let (($x1721 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x1241 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0))))
 (let (($x1517 (not $x1241)))
 (let (($x833 (bvsle (_ bv1 32) bound_j_0)))
 (=> (and $x833 (bvslt bound_j_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc))) $x1517)))))
 ))
 (xor $x1721 $x923))))
(check-sat)
