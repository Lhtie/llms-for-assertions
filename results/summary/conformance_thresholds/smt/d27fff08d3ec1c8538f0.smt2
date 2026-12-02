; A: assert (word != null && \old(this.contains(word))) => \forall int i; 0 <= i && i <= word.length(); this.countPrefix(word.substring(0, i)) == \old(this.countPrefix(word.substring(0, i))) - 1;
; B: assert (\old(this.contains(word)) && word != null) => (\forall int i; 0 <= i && i <= word.length(); this.countPrefix(word.substring(0, i)) == \old(this.countPrefix(word.substring(0, i))) - 1);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c53699d6ab5522b68bdb ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_75bb4e55b1f5f6b0a49d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_bb5d503709a9a8f40bcc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1513 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x3235 (s_c53699d6ab5522b68bdb s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let ((?x613 (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x3301 (and (bvsle (_ bv0 32) bound_i_0) (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x3301 (= ?x613 (bvsub ?x3235 (_ bv1 32))))))))
 ))
 (let (($x1971 (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true)))
 (let (($x1020 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1488 (=> (and $x1020 $x1971) $x1513)))
 (let (($x787 (=> (and $x1971 $x1020) $x1513)))
 (xor $x787 $x1488)))))))
(check-sat)
