; A: assert (this.isEmpty() => \result == null) && (!this.isEmpty() => \result.equals(this.last()));
; B: assert (\old(this.isEmpty()) => \result == null) && (!\old(this.isEmpty()) => \result.equals(\old(this.last())));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_948384e10758afbbbeb9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_56ae8ced57dc95782910 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_93ec090e11a138b42046 ((_ BitVec 32)) Bool)
(assert
 (let (($x681 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_948384e10758afbbbeb9 s_d82aaea33246aeac60c6))))
 (let (($x3174 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1577 (not $x3174)))
 (let (($x2665 (and (=> $x3174 (= (_ bv0 32) s_c77e345f5816a540dc5c)) (=> $x1577 $x681))))
 (let (($x1310 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_56ae8ced57dc95782910 s_d82aaea33246aeac60c6))))
 (let (($x1288 (s_93ec090e11a138b42046 s_d82aaea33246aeac60c6)))
 (let (($x1645 (not $x1288)))
 (let (($x2429 (and (=> $x1288 (= (_ bv0 32) s_c77e345f5816a540dc5c)) (=> $x1645 $x1310))))
 (xor $x2429 $x2665))))))))))
(check-sat)
