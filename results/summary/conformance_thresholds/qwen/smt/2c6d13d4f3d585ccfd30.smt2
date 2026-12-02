; A: assert (\old(this.containsKey(key)) => !this.containsKey(key));
; B: assert (\old(this.containsKey(key)) => !this.containsKey(key)) && (\old(this.containsKey(key)) => !this.containsValue(\old(this.get(key))));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_4ce9413b520fea8f82e5 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a484007ed1354ed5f057 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_2063434d594be8e7d106 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_3eb6cdce940dce916872 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1951 (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057))))
 (let (($x1545 (not $x1951)))
 (let (($x2300 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x382 (not (s_3eb6cdce940dce916872 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057))))
 (let (($x980 (=> $x2300 $x382)))
 (let (($x375 (and $x980 (=> $x2300 $x1545))))
 (xor $x980 $x375))))))))
(check-sat)
