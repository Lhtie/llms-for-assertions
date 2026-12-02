; A: assert (index >= 0 && index < this.size() && role != null) => this.get(index).equals(role);
; B: assert (0 <= index && index < this.size() && role != null) => this.get(index).equals(role);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2732 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_976f8a972b3e6d6f6e0c)))
 (let ((?x911 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x850 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1172 (and (and $x850 (bvslt s_56d58c19e0e0d67b979a ?x911)) (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true))))
 (let (($x1942 (=> $x1172 $x2732)))
 (xor $x1942 $x1942)))))))
(check-sat)
