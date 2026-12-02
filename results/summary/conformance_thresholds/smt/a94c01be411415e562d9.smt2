; A: assert ((\result == null) => \old(this.isEmpty())) && (\old(this.isEmpty()) => (\result == null));
; B: assert (\old(this.isEmpty()) => \result == null) && (!\old(this.isEmpty()) => \result != null);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1020 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x1577 (not $x1020)))
 (let (($x2383 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x2357 (=> $x1020 $x2383)))
 (let (($x886 (and $x2357 (=> $x1577 (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true)))))
 (let (($x1612 (and (=> $x2383 $x1020) $x2357)))
 (xor $x1612 $x886))))))))
(check-sat)
