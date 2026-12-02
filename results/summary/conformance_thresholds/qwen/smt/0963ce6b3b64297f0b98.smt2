; A: assert \forall int j; 0 <= j && j <= word.length(); this.startsWith(word.substring(0, j)) && this.countPrefix(word.substring(0, j)) > 0;
; B: assert \forall int j; 0<=j && j<=word.length(); this.startsWith(word.substring(0, j)) && this.countPrefix(word.substring(0, j)) > 0;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_bb5d503709a9a8f40bcc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_dc927382f7134f4ef984 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2052 (forall ((bound_j_0 (_ BitVec 32)) )(let ((?x1999 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_j_0)))
 (let ((?x23 (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 ?x1999)))
 (let (($x967 (s_dc927382f7134f4ef984 s_d82aaea33246aeac60c6 ?x1999)))
 (let (($x1149 (and (bvsle (_ bv0 32) bound_j_0) (bvsle bound_j_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))))
 (=> $x1149 (and $x967 (bvslt (_ bv0 32) ?x23))))))))
 ))
 (xor $x2052 $x2052)))
(check-sat)
