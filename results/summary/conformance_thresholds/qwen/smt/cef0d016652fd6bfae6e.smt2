; A: assert !\old(this.contains(word)) => \result == true;
; B: assert !\old(this.contains(word)) => \result == false;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x2552 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_4d194b4ae3c7162c84dc)))
 (let (($x1960 (not $x2552)))
 (let (($x833 (=> $x1960 (= s_c77e345f5816a540dc5c false))))
 (let (($x1546 (=> $x1960 (= s_c77e345f5816a540dc5c true))))
 (xor $x1546 $x833))))))
(check-sat)
