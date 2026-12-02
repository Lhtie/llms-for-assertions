; A: assert !\old(this.isEmpty()) => this.size() == \old(this.size()) - 1;
; B: assert (\old(this.size()) > 0) => (\result != null && this.size() == \old(this.size()) - 1);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let ((?x354 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1085 (= ?x354 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x238 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) (and (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x1085))))
 (let (($x2159 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x1085)))
 (xor $x2159 $x238))))))
(check-sat)
