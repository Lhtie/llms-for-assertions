; A: assert this.add(e) => this.size() == \old(this.size()) + 1;
; B: assert this.add(e) => this.size() == \old(this.size()) + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_2f48fec9228e1e97df6a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let ((?x982 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1528 (s_2f48fec9228e1e97df6a s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x1870 (=> $x1528 (= ?x982 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (xor $x1870 $x1870)))))
(check-sat)
