; A: assert \result => \forall int i; 0 < i && i <= word.length(); !\old(this.contains(word.substring(0, i)));
; B: assert \forall int i; 0 < i && i < word.length(); !this.contains(word.substring(0, i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_75bb4e55b1f5f6b0a49d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1645 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x282 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x3320 (not $x282)))
 (let (($x1392 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x1392 (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc))) $x3320)))))
 ))
 (let (($x2315 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x279 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x2963 (not $x279)))
 (let ((?x563 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))
 (let (($x2682 (bvsle bound_i_0 ?x563)))
 (let (($x1392 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x1392 $x2682) $x2963)))))))
 ))
 (let (($x3377 (=> s_c77e345f5816a540dc5c $x2315)))
 (xor $x3377 $x1645)))))
(check-sat)
