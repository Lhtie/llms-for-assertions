; A: assert (\old(this.contains(e)) => this.size() == \old(this.size())) && (!\old(this.contains(e)) => this.size() == \old(this.size()) + 1);
; B: assert !\old(this.contains(e)) => this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let ((?x1960 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2651 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x2559 (not $x2651)))
 (let (($x1940 (=> $x2559 (= ?x1960 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x448 (and (=> $x2651 (= ?x1960 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x1940)))
 (xor $x448 $x1940)))))))
(check-sat)
