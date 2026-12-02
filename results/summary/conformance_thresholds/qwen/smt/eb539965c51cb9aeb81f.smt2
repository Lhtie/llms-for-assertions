; A: assert \old(this.size()) > 0 => \result != null;
; B: assert \old(this.size()) == 0 => \result == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x782 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x991 (=> (= (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x782)))
 (let (($x732 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true))))
 (xor $x732 $x991)))))
(check-sat)
