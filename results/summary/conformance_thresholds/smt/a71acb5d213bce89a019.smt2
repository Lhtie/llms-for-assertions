; A: assert (\old(this.isEmpty()) => \result == null) && (!\old(this.isEmpty()) => \result.equals(\old(this.first())) && !this.contains(\result));
; B: assert (\old(this.isEmpty()) => \result == null) && (!\old(this.isEmpty()) => \result.equals(\old(this.first())));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e955af973fab4aa56e18 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x955 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_e955af973fab4aa56e18 s_d82aaea33246aeac60c6))))
 (let (($x1377 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1288 (not $x1377)))
 (let (($x3379 (=> $x1377 (= (_ bv0 32) s_c77e345f5816a540dc5c))))
 (let (($x2017 (and $x3379 (=> $x1288 $x955))))
 (let (($x3182 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x3101 (and $x955 $x3182)))
 (let (($x3139 (and $x3379 (=> $x1288 $x3101))))
 (xor $x3139 $x2017))))))))))
(check-sat)
