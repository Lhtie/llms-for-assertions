; A: assert index >= 0 && index < this.size() => this.get(index + 1).equals(element);
; B: assert index >= 0 && index <= this.size() => this.get(index).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x800 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let ((?x914 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x974 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1783 (and $x974 (bvsle s_56d58c19e0e0d67b979a ?x914))))
 (let (($x136 (=> $x1783 $x800)))
 (let ((?x168 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd s_56d58c19e0e0d67b979a (_ bv1 32)))))
 (let (($x1304 (=> (and $x974 (bvslt s_56d58c19e0e0d67b979a ?x914)) (s_3f9d4b916efcf28b397a ?x168 s_b89776d22c730df59324))))
 (xor $x1304 $x136)))))))))
(check-sat)
