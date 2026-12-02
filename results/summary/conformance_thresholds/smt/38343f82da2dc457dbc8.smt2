; A: assert (\old(this.size()) > 0) => (this.size() == \old(this.size()) - 1);
; B: assert (!\old(this.isEmpty())) => this.size() == \old(this.size()) - 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let ((?x3320 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1827 (= ?x3320 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1940 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x1827)))
 (let (($x3381 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x1827)))
 (xor $x3381 $x1940))))))
(check-sat)
