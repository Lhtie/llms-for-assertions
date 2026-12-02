; A: assert this.get(index).equals(element);
; B: assert java.util.Objects.equals(this.get(index), element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_9b2294887d55f44d01d5 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x389 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x419 (s_9b2294887d55f44d01d5 ?x389 s_b89776d22c730df59324)))
 (let (($x1011 (s_3f9d4b916efcf28b397a ?x389 s_b89776d22c730df59324)))
 (xor $x1011 $x419)))))
(check-sat)
