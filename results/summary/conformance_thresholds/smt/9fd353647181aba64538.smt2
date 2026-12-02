; A: assert \result == null => (!\old(this.containsKey(key)) || \old(this.get(key)) == null);
; B: assert (\result == null) => (!\old(this.containsKey(key)) || \old(this.get(key)) == null);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a484007ed1354ed5f057 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_2063434d594be8e7d106 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x118 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x163 (not (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057))))
 (let (($x241 (=> (= (_ bv0 32) s_c77e345f5816a540dc5c) (or $x163 (= (_ bv0 32) ?x118)))))
 (xor $x241 $x241)))))
(check-sat)
