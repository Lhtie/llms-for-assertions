; A: assert \forall int i; 0 < i && i < word.length(); !this.keysWithPrefix(word.substring(0,i)).contains(word);
; B: assert \forall int i; 0 < i && i <= word.length(); !this.keysWithPrefix(word.substring(0, i)).contains(word);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_5ffd8c7ff8628616ad5c ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1587 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x3398 (s_5ffd8c7ff8628616ad5c s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x1392 (not (s_e8b5493f6d84cc864c48 ?x3398 s_4d194b4ae3c7162c84dc))))
 (let ((?x1267 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))
 (let (($x1076 (bvsle bound_i_0 ?x1267)))
 (let (($x2429 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x2429 $x1076) $x1392)))))))
 ))
 (let (($x3002 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x3398 (s_5ffd8c7ff8628616ad5c s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x1392 (not (s_e8b5493f6d84cc864c48 ?x3398 s_4d194b4ae3c7162c84dc))))
 (let (($x2429 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x2429 (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc))) $x1392)))))
 ))
 (xor $x3002 $x1587))))
(check-sat)
