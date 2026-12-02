; A: assert this.elementAt(0).equals(obj);
; B: assert this.firstElement().equals(obj);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_81a333edf40a254e9ffa ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1048 (s_3f9d4b916efcf28b397a (s_81a333edf40a254e9ffa s_d82aaea33246aeac60c6) s_c1fd710d48498510f1cf)))
 (let (($x1550 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 (_ bv0 32)) s_c1fd710d48498510f1cf)))
 (xor $x1550 $x1048))))
(check-sat)
