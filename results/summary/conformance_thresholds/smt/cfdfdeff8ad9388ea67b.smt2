; A: assert (\old(this.contains(element1)) && \old(this.contains(element2))) => this.inSameSet(element1, element2);
; B: assert this.inSameSet(\old(this.find(element1)), \old(this.find(element2)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_80607d3bfd810cbb0a02 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_792a60ca075cabbfa0ed ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6dcd0e2c38b60b6a4bf2 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_4a69ef3c9a3bf6fa1c84 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x2317 (s_80607d3bfd810cbb0a02 s_d82aaea33246aeac60c6 (s_792a60ca075cabbfa0ed s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84) (s_792a60ca075cabbfa0ed s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2))))
 (let (($x760 (s_80607d3bfd810cbb0a02 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x1941 (and (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84) (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2))))
 (let (($x2682 (=> $x1941 $x760)))
 (xor $x2682 $x2317))))))
(check-sat)
