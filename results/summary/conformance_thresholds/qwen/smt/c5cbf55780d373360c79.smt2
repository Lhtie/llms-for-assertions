; A: assert this.get(0).equals(obj);
; B: assert this.get(this.size() - 1).equals(obj);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x146 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1431 (s_3f9d4b916efcf28b397a ?x146 s_c1fd710d48498510f1cf)))
 (let (($x688 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (_ bv0 32)) s_c1fd710d48498510f1cf)))
 (xor $x688 $x1431)))))
(check-sat)
