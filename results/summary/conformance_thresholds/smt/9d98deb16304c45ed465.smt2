; A: assert (\old(this.containsKey(key))) => \result == \old(this.get(key));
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
 (let ((?x1935 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x2574 (s_3f9d4b916efcf28b397a ?x1935 s_c77e345f5816a540dc5c)))
 (let (($x1197 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x1466 (=> $x1197 $x2574)))
 (let (($x337 (= s_c77e345f5816a540dc5c ?x1935)))
 (let (($x2508 (=> $x1197 $x337)))
 (xor $x2508 $x1466))))))))
(check-sat)
