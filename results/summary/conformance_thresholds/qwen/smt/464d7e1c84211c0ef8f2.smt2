; A: assert index >= 0 && index <= this.size() && role != null => this.get(index).equals(role);
; B: assert this.get(index).equals(role);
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
 (let (($x484 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_976f8a972b3e6d6f6e0c)))
 (let (($x1209 (bvsle s_56d58c19e0e0d67b979a (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))
 (let (($x938 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x39 (=> (and (and $x938 $x1209) (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true)) $x484)))
 (xor $x39 $x484))))))
(check-sat)
