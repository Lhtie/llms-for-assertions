; A: assert this.inSameSet(element1, element2);
; B: assert (\old(this.contains(element1)) && \old(this.contains(element2))) => this.inSameSet(element1, element2);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_80607d3bfd810cbb0a02 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_6dcd0e2c38b60b6a4bf2 () (_ BitVec 32))
(declare-fun s_4a69ef3c9a3bf6fa1c84 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x367 (s_80607d3bfd810cbb0a02 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x3541 (and (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84) (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2))))
 (let (($x2032 (=> $x3541 $x367)))
 (xor $x367 $x2032)))))
(check-sat)
