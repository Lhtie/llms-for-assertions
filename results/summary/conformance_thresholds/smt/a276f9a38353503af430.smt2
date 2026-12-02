; A: assert !this.inSameSet(element1, element2);
; B: assert (this.contains(element1) && this.contains(element2)) => !this.inSameSet(element1, element2);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_80607d3bfd810cbb0a02 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_6dcd0e2c38b60b6a4bf2 () (_ BitVec 32))
(declare-fun s_4a69ef3c9a3bf6fa1c84 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x3301 (s_80607d3bfd810cbb0a02 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84 s_6dcd0e2c38b60b6a4bf2)))
 (let (($x563 (not $x3301)))
 (let (($x3377 (and (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_4a69ef3c9a3bf6fa1c84) (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_6dcd0e2c38b60b6a4bf2))))
 (let (($x282 (=> $x3377 $x563)))
 (xor $x563 $x282))))))
(check-sat)
