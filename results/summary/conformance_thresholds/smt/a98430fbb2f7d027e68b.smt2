; A: assert (\old(this.size()) > 0) => (this.size() == \old(this.size()) - 1);
; B: assert (\old(this.size()) > 0) => this.size() == \old(this.size()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x2558 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1623 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) (= ?x2558 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (xor $x1623 $x1623))))
(check-sat)
