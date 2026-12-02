; A: assert (\old(this.contains(obj)) => \result == true);
; B: assert \old(this.contains(obj)) => \result == true;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x853 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_c1fd710d48498510f1cf)))
 (let (($x1869 (=> $x853 (= s_c77e345f5816a540dc5c true))))
 (xor $x1869 $x1869))))
(check-sat)
