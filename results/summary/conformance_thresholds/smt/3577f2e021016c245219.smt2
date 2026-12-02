; A: assert (!\old(this.contains(element)) => this.size() == \old(this.size()) + 2);
; B: assert (!\old(this.contains(element))) => this.size() == \old(this.size()) + 2;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let ((?x282 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1829 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x2650 (=> (not $x1829) (= ?x282 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv2 32))))))
 (xor $x2650 $x2650)))))
(check-sat)
