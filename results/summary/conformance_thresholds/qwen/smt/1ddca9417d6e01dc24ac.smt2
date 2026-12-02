; A: assert \old(!this.empty()) => \result.equals(\old(this.get(0)));
; B: assert !\old(this.empty()) => \result.equals(\old(this.peek()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8f12fbce1fc8a2945b00 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_b5a8490f4283bb2aa8cf ((_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x232 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_8f12fbce1fc8a2945b00 s_d82aaea33246aeac60c6))))
 (let (($x2155 (s_b5a8490f4283bb2aa8cf s_d82aaea33246aeac60c6)))
 (let (($x480 (not $x2155)))
 (let (($x1253 (=> $x480 $x232)))
 (let (($x1284 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (_ bv0 32)))))
 (let (($x2419 (=> $x480 $x1284)))
 (xor $x2419 $x1253))))))))
(check-sat)
