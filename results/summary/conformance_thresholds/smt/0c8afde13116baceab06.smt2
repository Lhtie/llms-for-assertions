; A: assert this.elementAt(this.size() - 1).equals(e);
; B: assert this.size() > 0 && this.get(this.size() - 1).equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1201 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x3315 (bvsub ?x1201 (_ bv1 32))))
 (let (($x82 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 ?x3315) s_0e232f9a67dcc3a77005)))
 (let (($x2574 (and (bvslt (_ bv0 32) ?x1201) $x82)))
 (let (($x122 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 ?x3315) s_0e232f9a67dcc3a77005)))
 (xor $x122 $x2574)))))))
(check-sat)
