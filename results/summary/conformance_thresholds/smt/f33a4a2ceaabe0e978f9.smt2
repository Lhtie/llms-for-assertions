; A: assert (this.containsKey(key)) => this.containsValue(\result);
; B: assert this.containsKey(key) => this.containsValue(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_4ce9413b520fea8f82e5 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_3eb6cdce940dce916872 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_a484007ed1354ed5f057 () (_ BitVec 32))
(assert
 (let (($x667 (s_4ce9413b520fea8f82e5 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c)))
 (let (($x1033 (s_3eb6cdce940dce916872 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x1471 (=> $x1033 $x667)))
 (xor $x1471 $x1471)))))
(check-sat)
