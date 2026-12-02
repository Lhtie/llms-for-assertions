; A: assert (\old(this.peek()) == null && \result == null) || (\old(this.peek()) != null && \result.equals(\old(this.peek())));
; B: assert (\old(this.size()) > 0 => \result.equals(\old(this.get(0)))) && (\old(this.size()) == 0 => \result == null);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_8f12fbce1fc8a2945b00 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x116 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x3506 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (_ bv0 32)))))
 (let (($x287 (and (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x3506) (=> (= (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x116))))
 (let ((?x3065 (s_8f12fbce1fc8a2945b00 s_d82aaea33246aeac60c6)))
 (let (($x684 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x3065)))
 (let (($x3436 (or (and (= (_ bv0 32) ?x3065) $x116) (and (and (distinct (_ bv0 32) ?x3065) true) $x684))))
 (xor $x3436 $x287))))))))
(check-sat)
