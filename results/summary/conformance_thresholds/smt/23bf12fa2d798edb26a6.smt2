; A: assert (0 <= index && index < \old(this.size())) => this.get(index).equals(element);
; B: assert (index >= 0 && index < this.size()) => this.get(index).equals(element);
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
 (let (($x1247 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let ((?x625 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1895 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1130 (=> (and $x1895 (bvslt s_56d58c19e0e0d67b979a ?x625)) $x1247)))
 (let ((?x2120 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2808 (=> (and $x1895 (bvslt s_56d58c19e0e0d67b979a ?x2120)) $x1247)))
 (xor $x2808 $x1130))))))))
(check-sat)
