; A: assert (\old(this.isEmpty()) => \result == null) && (!\old(this.isEmpty()) => \result.equals(\old(this.first())));
; B: assert ((\old(this.size()) == 0) => \result == null) && ((\old(this.size()) > 0) => \result.equals(\old(this.first())));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_e955af973fab4aa56e18 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x955 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_e955af973fab4aa56e18 s_d82aaea33246aeac60c6))))
 (let (($x919 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x1689 (and (=> (= (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x919) (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x955))))
 (let (($x2017 (and (=> (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6) $x919) (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x955))))
 (xor $x2017 $x1689))))))
(check-sat)
