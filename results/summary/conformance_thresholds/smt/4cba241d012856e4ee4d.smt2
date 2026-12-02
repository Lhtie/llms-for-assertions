; A: assert (role != null && index >= 0 && index <= \old(this.size())) => this.contains(role);
; B: assert (0 <= index && index <= \old(this.size()) && role != null) => this.contains(role);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x3451 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_976f8a972b3e6d6f6e0c)))
 (let (($x2533 (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true)))
 (let (($x842 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x180 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x822 (=> (and (and $x180 $x842) $x2533) $x3451)))
 (let (($x891 (=> (and (and $x2533 $x180) $x842) $x3451)))
 (xor $x891 $x822))))))))
(check-sat)
