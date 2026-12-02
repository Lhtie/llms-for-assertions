; A: assert (index >= 0 && index <= this.size() && role != null) => this.contains(role);
; B: assert this.contains(role);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x2677 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_976f8a972b3e6d6f6e0c)))
 (let (($x1209 (bvsle s_56d58c19e0e0d67b979a (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))
 (let (($x938 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1870 (=> (and (and $x938 $x1209) (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true)) $x2677)))
 (xor $x1870 $x2677))))))
(check-sat)
