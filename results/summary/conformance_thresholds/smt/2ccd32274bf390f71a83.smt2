; A: assert (!\old(this.isEmpty())) => \result.equals(\old(this.peekFirst()));
; B: assert (\old(this.size()) > 0) => \result.equals(\old(this.peekFirst()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8e070db9891efd7ffd86 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x3454 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_8e070db9891efd7ffd86 s_d82aaea33246aeac60c6))))
 (let (($x2372 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x3454)))
 (let (($x2938 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x3454)))
 (xor $x2938 $x2372)))))
(check-sat)
