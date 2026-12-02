; A: assert index >= 0 && index < \old(this.size()) => this.get(index).equals(attribute);
; B: assert (index >= 0 && index < \old(this.size())) => this.get(index).equals(attribute);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0dab96c048187c02ce29 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x813 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_0dab96c048187c02ce29)))
 (let ((?x1876 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x375 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2724 (=> (and $x375 (bvslt s_56d58c19e0e0d67b979a ?x1876)) $x813)))
 (xor $x2724 $x2724))))))
(check-sat)
