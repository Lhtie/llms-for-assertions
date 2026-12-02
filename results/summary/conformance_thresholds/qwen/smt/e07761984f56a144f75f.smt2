; A: assert index >= 0 && index <= this.size() && this.get(index).equals(element);
; B: assert index >= 0 && index <= this.size() => this.get(0).equals(element) == (index == 0);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x923 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (_ bv0 32)) s_b89776d22c730df59324)))
 (let (($x1913 (bvsle s_56d58c19e0e0d67b979a (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))
 (let (($x2130 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x423 (and $x2130 $x1913)))
 (let (($x1281 (=> $x423 (= $x923 (= (_ bv0 32) s_56d58c19e0e0d67b979a)))))
 (let (($x2113 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let (($x2016 (and $x423 $x2113)))
 (xor $x2016 $x1281)))))))))
(check-sat)
