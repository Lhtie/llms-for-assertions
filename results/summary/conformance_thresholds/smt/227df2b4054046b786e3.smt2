; A: assert \old(this.containsKey(key)) => (!this.containsKey(key) && !this.containsValue(\old(this.get(key))));
; B: assert \old(this.containsKey(key)) => !this.containsValue(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_4ce9413b520fea8f82e5 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_2063434d594be8e7d106 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_a484007ed1354ed5f057 () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3eb6cdce940dce916872 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1096 (not (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x1197 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x1167 (=> $x1197 $x1096)))
 (let (($x1103 (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057))))
 (let (($x2409 (not (s_3eb6cdce940dce916872 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057))))
 (let (($x2016 (and $x2409 (not $x1103))))
 (let (($x2730 (=> $x1197 $x2016)))
 (xor $x2730 $x1167)))))))))
(check-sat)
