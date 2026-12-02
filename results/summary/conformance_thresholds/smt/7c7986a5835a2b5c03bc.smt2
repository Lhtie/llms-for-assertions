; A: assert \forall int i; 0 < i && i < word.length(); !this.keysWithPrefix(word.substring(0,i)).contains(word);
; B: assert \old(this.contains(word)) => (\forall int i; 0 < i && i <= word.length(); !this.keysWithPrefix(word.substring(0, i)).contains(word));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_5ffd8c7ff8628616ad5c ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x2858 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x3315 (s_5ffd8c7ff8628616ad5c s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x887 (not (s_e8b5493f6d84cc864c48 ?x3315 s_4d194b4ae3c7162c84dc))))
 (let ((?x2080 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))
 (let (($x2842 (bvsle bound_i_0 ?x2080)))
 (let (($x820 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x820 $x2842) $x887)))))))
 ))
 (let (($x1543 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1076 (=> $x1543 $x2858)))
 (let (($x1247 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x3315 (s_5ffd8c7ff8628616ad5c s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x887 (not (s_e8b5493f6d84cc864c48 ?x3315 s_4d194b4ae3c7162c84dc))))
 (let (($x820 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x820 (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc))) $x887)))))
 ))
 (xor $x1247 $x1076))))))
(check-sat)
