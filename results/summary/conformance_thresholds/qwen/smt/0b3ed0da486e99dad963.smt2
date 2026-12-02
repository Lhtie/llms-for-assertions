; A: assert \forall int j; 0<=j && j<=word.length(); this.countPrefix(word.substring(0, j)) == \old(this.countPrefix(word.substring(0, j))) + (\old(!this.contains(word)) ? 1 : 0);
; B: assert \forall int j; 0<=j && j<=word.length(); this.countPrefix(word.substring(0, j)) == \old(this.countPrefix(word.substring(0, j))) + (\result ? 1 : 0);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_c53699d6ab5522b68bdb ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_75bb4e55b1f5f6b0a49d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_bb5d503709a9a8f40bcc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1721 (forall ((bound_j_0 (_ BitVec 32)) )(let ((?x49 (ite s_c77e345f5816a540dc5c (_ bv1 32) (_ bv0 32))))
 (let ((?x1432 (s_c53699d6ab5522b68bdb s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0))))
 (let ((?x1546 (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0))))
 (let (($x1466 (and (bvsle (_ bv0 32) bound_j_0) (bvsle bound_j_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1466 (= ?x1546 (bvadd ?x1432 ?x49))))))))
 ))
 (let (($x2010 (forall ((bound_j_0 (_ BitVec 32)) )(let (($x1352 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let ((?x1432 (s_c53699d6ab5522b68bdb s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0))))
 (let ((?x1546 (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0))))
 (let (($x1466 (and (bvsle (_ bv0 32) bound_j_0) (bvsle bound_j_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1466 (= ?x1546 (bvadd ?x1432 (ite (not $x1352) (_ bv1 32) (_ bv0 32))))))))))
 ))
 (xor $x2010 $x1721))))
(check-sat)
