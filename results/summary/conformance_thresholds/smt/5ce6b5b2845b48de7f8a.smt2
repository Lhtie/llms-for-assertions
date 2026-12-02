; A: assert \result => \forall int i; 0 <= i && i <= word.length(); this.countPrefix(word.substring(0, i)) == \old(this.countPrefix(word.substring(0, i))) + 1;
; B: assert \result => (\forall int i; 0 <= i && i <= word.length(); this.countPrefix(word.substring(0, i)) == \old(this.countPrefix(word.substring(0, i))) + 1);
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
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1288 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x623 (s_c53699d6ab5522b68bdb s_d82aaea33246aeac60c6 (s_75bb4e55b1f5f6b0a49d s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let ((?x1168 (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x3284 (and (bvsle (_ bv0 32) bound_i_0) (bvsle bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x3284 (= ?x1168 (bvadd ?x623 (_ bv1 32))))))))
 ))
 (let (($x1387 (=> s_c77e345f5816a540dc5c $x1288)))
 (xor $x1387 $x1387))))
(check-sat)
