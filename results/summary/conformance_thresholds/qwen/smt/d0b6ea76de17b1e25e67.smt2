; A: assert word != null && \old(this.contains(word)) => \forall int i; 0<=i && i<=word.length(); this.countPrefix(word.substring(0, i)) == \old(this.countPrefix(word.substring(0, i))) - 1;
; B: assert \forall int i; 0 <= i && i < word.length(); \old(this.countPrefix(word.substring(0, i))) == this.countPrefix(word.substring(0, i)) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_bb5d503709a9a8f40bcc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c53699d6ab5522b68bdb ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_75bb4e55b1f5f6b0a49d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1799 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2448 (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let ((?x2566 (s_c53699d6ab5522b68bdb s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x1466 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1466 (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc))) (= ?x2566 (bvadd ?x2448 (_ bv1 32))))))))
 ))
 (let (($x856 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2566 (s_c53699d6ab5522b68bdb s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let ((?x2448 (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x1466 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x1149 (and $x1466 (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1149 (= ?x2448 (bvsub ?x2566 (_ bv1 32)))))))))
 ))
 (let (($x772 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1604 (=> (and (and (distinct (_ bv0 32) s_4d194b4ae3c7162c84dc) true) $x772) $x856)))
 (xor $x1604 $x1799))))))
(check-sat)
