; A: assert this.size() == \old(this.size()) - 1;
; B: assert (0 <= index && index < \old(this.size())) => this.size() == \old(this.size()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let ((?x2163 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2634 (= ?x2163 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let ((?x685 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x2759 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1985 (=> (and $x2759 (bvslt s_56d58c19e0e0d67b979a ?x685)) $x2634)))
 (xor $x2634 $x1985)))))))
(check-sat)
