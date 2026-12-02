; A: assert (index >= 0 && index <= \old(this.size()) && role != null) => this.get(index).equals(role);
; B: assert (0 <= index && index <= \old(this.size()) && role != null) => this.get(index).equals(role);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x100 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_976f8a972b3e6d6f6e0c)))
 (let (($x850 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x2107 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1574 (=> (and (and $x2107 $x850) (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true)) $x100)))
 (xor $x1574 $x1574))))))
(check-sat)
