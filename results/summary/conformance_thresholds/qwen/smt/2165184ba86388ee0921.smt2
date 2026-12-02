; A: assert index >= 0 && index < \old(this.size()) => this.get(index).equals(element);
; B: assert index >= 0 && index < this.size() => this.get(index).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2622 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let ((?x20 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x58 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1107 (=> (and $x58 (bvslt s_56d58c19e0e0d67b979a ?x20)) $x2622)))
 (let ((?x882 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2162 (=> (and $x58 (bvslt s_56d58c19e0e0d67b979a ?x882)) $x2622)))
 (xor $x2162 $x1107))))))))
(check-sat)
