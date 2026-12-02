; A: assert \old(this.containsKey(key)) => \result.equals(\old(this.get(key)));
; B: assert (key == null ? \old(this.get(null)) : \old(this.get(key))).equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a484007ed1354ed5f057 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_2063434d594be8e7d106 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x901 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let ((?x387 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (_ bv0 32))))
 (let (($x2271 (s_3f9d4b916efcf28b397a (ite (= (_ bv0 32) s_a484007ed1354ed5f057) ?x387 ?x901) s_c77e345f5816a540dc5c)))
 (let (($x1446 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x901)))
 (let (($x2300 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x20 (=> $x2300 $x1446)))
 (xor $x20 $x2271))))))))
(check-sat)
