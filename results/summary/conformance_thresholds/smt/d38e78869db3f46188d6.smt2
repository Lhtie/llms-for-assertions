; A: assert (\old(this.size()) > 0) => \result == \old(this.getLast());
; B: assert (!\old(this.isEmpty())) => \result.equals(\old(this.getLast()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0ce0c1332a0369ecde18 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1659 (s_0ce0c1332a0369ecde18 s_d82aaea33246aeac60c6)))
 (let (($x1531 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x1659)))
 (let (($x2200 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x1531)))
 (let (($x1456 (= s_c77e345f5816a540dc5c ?x1659)))
 (let (($x1197 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x1456)))
 (xor $x1197 $x2200)))))))
(check-sat)
