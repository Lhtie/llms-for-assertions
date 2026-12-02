; A: assert \old(!this.empty()) => ((\result == null && \old(this.peek()) == null) || (\result != null && \result.equals(\old(this.peek()))));
; B: assert !\old(this.empty()) => ((\result == null && \old(this.peek()) == null) || (\result != null && \result.equals(\old(this.peek()))));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8f12fbce1fc8a2945b00 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_b5a8490f4283bb2aa8cf ((_ BitVec 32)) Bool)
(assert
 (let ((?x1201 (s_8f12fbce1fc8a2945b00 s_d82aaea33246aeac60c6)))
 (let (($x331 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x1201)))
 (let (($x894 (or (and (= (_ bv0 32) s_c77e345f5816a540dc5c) (= (_ bv0 32) ?x1201)) (and (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x331))))
 (let (($x1813 (=> (not (s_b5a8490f4283bb2aa8cf s_d82aaea33246aeac60c6)) $x894)))
 (xor $x1813 $x1813))))))
(check-sat)
