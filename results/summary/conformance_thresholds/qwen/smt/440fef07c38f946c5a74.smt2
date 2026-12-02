; A: assert \forall int j; 0 <= j && j <= word.length(); this.startsWith(word.substring(0, j));
; B: assert \forall int j; 0<=j && j<=word.length(); this.startsWith(word.substring(0, j));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_dc927382f7134f4ef984 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2089 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x24 (s_dc927382f7134f4ef984 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0))))
 (let (($x1517 (and (bvsle (_ bv0 32) bound_j_0) (bvsle bound_j_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1517 $x24))))
 ))
 (xor $x2089 $x2089)))
(check-sat)
