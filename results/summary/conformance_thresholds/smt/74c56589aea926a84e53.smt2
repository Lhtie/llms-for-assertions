; A: assert (!this.containsKey(key)) => \result == null;
; B: assert (!\old(this.containsKey(key))) => \result == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_2063434d594be8e7d106 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_a484007ed1354ed5f057 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_3eb6cdce940dce916872 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x1713 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x1818 (s_2063434d594be8e7d106 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x749 (=> (not $x1818) $x1713)))
 (let (($x1033 (s_3eb6cdce940dce916872 s_d82aaea33246aeac60c6 s_a484007ed1354ed5f057)))
 (let (($x241 (=> (not $x1033) $x1713)))
 (xor $x241 $x749)))))))
(check-sat)
