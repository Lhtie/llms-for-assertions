; A: assert (\old(this.size()) > 0) => (\result != null && this.size() == \old(this.size()) - 1);
; B: assert !\old(this.isEmpty()) => \old(this.size()) == this.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x1284 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1960 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) (= ?x1284 (bvadd (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x118 (and (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (bvsub ?x1284 (_ bv1 32))))))
 (let (($x238 (=> (bvslt (_ bv0 32) ?x1284) $x118)))
 (xor $x238 $x1960))))))
(check-sat)
