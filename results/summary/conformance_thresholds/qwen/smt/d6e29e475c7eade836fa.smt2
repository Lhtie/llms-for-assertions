; A: assert o.equals(this.get(this.size() - 1));
; B: assert this.get(this.size() - 1).equals(o);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x375 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1915 (s_3f9d4b916efcf28b397a ?x375 s_64aec5de4e4d136c0054)))
 (let (($x66 (s_3f9d4b916efcf28b397a s_64aec5de4e4d136c0054 ?x375)))
 (xor $x66 $x1915)))))
(check-sat)
