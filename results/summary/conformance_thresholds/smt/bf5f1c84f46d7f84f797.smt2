; A: assert (role != null && 0 <= index && index <= \old(this.size())) => this.contains(role);
; B: assert (index >= 0 && index <= \old(this.size()) && role != null) => this.contains(role);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x727 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_976f8a972b3e6d6f6e0c)))
 (let (($x54 (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true)))
 (let (($x850 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x2107 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1623 (=> (and (and $x2107 $x850) $x54) $x727)))
 (let (($x1205 (=> (and (and $x54 $x2107) $x850) $x727)))
 (xor $x1205 $x1623))))))))
(check-sat)
