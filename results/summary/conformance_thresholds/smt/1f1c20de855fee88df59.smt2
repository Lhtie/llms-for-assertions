; A: assert \result => \forall int i; 0 <= i && i <= word.length(); !this.keysWithPrefix(word.substring(0, i)).contains(word);
; B: assert \forall int i; 0 <= i && i <= word.length(); !this.keysWithPrefix(word.substring(0, i)).contains(word);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_5ffd8c7ff8628616ad5c ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x3101 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1645 (s_5ffd8c7ff8628616ad5c s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x2387 (not (s_e8b5493f6d84cc864c48 ?x1645 s_4d194b4ae3c7162c84dc))))
 (let (($x955 (and (bvsle (_ bv0 32) bound_i_0) (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x955 $x2387)))))
 ))
 (let (($x3182 (=> s_c77e345f5816a540dc5c $x3101)))
 (xor $x3182 $x3101))))
(check-sat)
