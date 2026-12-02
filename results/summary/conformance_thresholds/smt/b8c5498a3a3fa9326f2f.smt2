; A: assert \old(this.containsKey(key)) => \result == \old(this.get(key));
; B: assert (\old(this.containsKey(key)) => \old(this.get(key)).equals(\result));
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
 (let ((?x118 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x1713 (s_3f9d4b916efcf28b397a ?x118 s_c77e345f5816a540dc5c)))
 (let (($x638 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x163 (=> $x638 $x1713)))
 (let (($x667 (= s_c77e345f5816a540dc5c ?x118)))
 (let (($x1471 (=> $x638 $x667)))
 (xor $x1471 $x163))))))))
(check-sat)
