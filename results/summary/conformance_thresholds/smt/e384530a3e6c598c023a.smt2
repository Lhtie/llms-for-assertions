; A: assert this.peek().equals(item);
; B: assert this.elementAt(0).equals(item);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3867654abf3f1cbaa48 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_0e673c4e2294fd98a698 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1267 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 (_ bv0 32)) s_d3867654abf3f1cbaa48)))
 (let (($x1365 (s_3f9d4b916efcf28b397a (s_0e673c4e2294fd98a698 s_d82aaea33246aeac60c6) s_d3867654abf3f1cbaa48)))
 (xor $x1365 $x1267))))
(check-sat)
