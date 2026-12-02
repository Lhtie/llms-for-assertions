; A: assert \old(this.containsKey(key)) => !this.containsValue(\result);
; B: assert \old(this.containsKey(key)) => !this.containsValue(\old(this.get(key)));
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
 (let (($x8 (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057))))
 (let (($x445 (not $x8)))
 (let (($x1687 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x1305 (=> $x1687 $x445)))
 (let (($x2257 (not (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x338 (=> $x1687 $x2257)))
 (xor $x338 $x1305))))))))
(check-sat)
