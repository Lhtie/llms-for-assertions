; A: assert (\old(this.isEmpty()) => \result == null) && (!\old(this.isEmpty()) => \result.equals(\old(this.last())));
; B: assert (\old(this.isEmpty()) => \result == null) && (!\old(this.isEmpty()) => \result.equals(\old(this.last())) && !this.contains(\result));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_948384e10758afbbbeb9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x3176 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x681 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_948384e10758afbbbeb9 s_d82aaea33246aeac60c6))))
 (let (($x2783 (and $x681 $x3176)))
 (let (($x3174 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1577 (not $x3174)))
 (let (($x2652 (=> $x3174 (= (_ bv0 32) s_c77e345f5816a540dc5c))))
 (let (($x1168 (and $x2652 (=> $x1577 $x2783))))
 (let (($x2665 (and $x2652 (=> $x1577 $x681))))
 (xor $x2665 $x1168))))))))))
(check-sat)
