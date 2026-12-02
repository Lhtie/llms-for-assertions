; A: assert this.firstElement().equals(obj);
; B: assert this.firstElement().equals(obj);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_81a333edf40a254e9ffa ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x1482 (s_3f9d4b916efcf28b397a (s_81a333edf40a254e9ffa s_d82aaea33246aeac60c6) s_c1fd710d48498510f1cf)))
 (xor $x1482 $x1482)))
(check-sat)
