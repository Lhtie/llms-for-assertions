; A: assert \old(this.get(1)).equals(\result);
; B: assert \result.equals(\old(this.peek()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8f12fbce1fc8a2945b00 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x935 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_8f12fbce1fc8a2945b00 s_d82aaea33246aeac60c6))))
 (let (($x1059 (s_3f9d4b916efcf28b397a (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (_ bv1 32)) s_c77e345f5816a540dc5c)))
 (xor $x1059 $x935))))
(check-sat)
