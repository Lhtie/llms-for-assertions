; A: assert (\old(this.peek()) == null && \result == null) || (\old(this.peek()) != null && \result.equals(\old(this.peek())));
; B: assert \result == \old(this.peek());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8f12fbce1fc8a2945b00 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x42 (s_8f12fbce1fc8a2945b00 s_d82aaea33246aeac60c6)))
 (let (($x910 (= s_c77e345f5816a540dc5c ?x42)))
 (let (($x2851 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x42)))
 (let (($x717 (or (and (= (_ bv0 32) ?x42) (= (_ bv0 32) s_c77e345f5816a540dc5c)) (and (and (distinct (_ bv0 32) ?x42) true) $x2851))))
 (xor $x717 $x910))))))
(check-sat)
