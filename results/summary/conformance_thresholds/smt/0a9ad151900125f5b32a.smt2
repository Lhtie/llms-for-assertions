; A: assert \old(this.containsKey(key)) => !this.containsValue(\result);
; B: assert (\old(this.containsKey(key)) => !this.containsValue(\old(this.get(key))));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_4ce9413b520fea8f82e5 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a484007ed1354ed5f057 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_2063434d594be8e7d106 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x1557 (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057))))
 (let (($x3100 (not $x1557)))
 (let (($x1840 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x1395 (=> $x1840 $x3100)))
 (let (($x231 (not (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x1093 (=> $x1840 $x231)))
 (xor $x1093 $x1395))))))))
(check-sat)
