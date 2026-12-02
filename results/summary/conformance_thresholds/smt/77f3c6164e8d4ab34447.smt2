; A: assert (this.contains(element1) && this.contains(element2)) => this.size() == \old(this.size());
; B: assert (\old(this.contains(element1)) && \old(this.contains(element2))) => this.size() == \old(this.size());
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_6dcd0e2c38b60b6a4bf2 () (_ BitVec 32))
(declare-fun s_4a69ef3c9a3bf6fa1c84 () (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x681 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x2301 (and (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84) (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2))))
 (let (($x3491 (=> $x2301 $x681)))
 (let (($x2253 (and (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84) (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2))))
 (let (($x1161 (=> $x2253 $x681)))
 (xor $x1161 $x3491)))))))
(check-sat)
