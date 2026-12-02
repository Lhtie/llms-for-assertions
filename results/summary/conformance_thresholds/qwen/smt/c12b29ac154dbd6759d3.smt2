; A: assert (index >= 0 && index < \old(this.size())) => this.get(index).equals(attribute);
; B: assert index >= 0 && index < this.size() => this.get(index).equals(attribute);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0dab96c048187c02ce29 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1355 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_0dab96c048187c02ce29)))
 (let ((?x15 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x24 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x39 (=> (and $x24 (bvslt s_56d58c19e0e0d67b979a ?x15)) $x1355)))
 (let ((?x7 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x92 (=> (and $x24 (bvslt s_56d58c19e0e0d67b979a ?x7)) $x1355)))
 (xor $x92 $x39))))))))
(check-sat)
