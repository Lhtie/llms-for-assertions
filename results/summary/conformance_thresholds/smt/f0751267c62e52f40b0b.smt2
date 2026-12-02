; A: assert this.elementAt(0).equals(e);
; B: assert this.elementAt(\old(this.size())).equals(e);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x497 (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x74 (s_3f9d4b916efcf28b397a ?x497 s_0e232f9a67dcc3a77005)))
 (let (($x2741 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 (_ bv0 32)) s_0e232f9a67dcc3a77005)))
 (xor $x2741 $x74)))))
(check-sat)
