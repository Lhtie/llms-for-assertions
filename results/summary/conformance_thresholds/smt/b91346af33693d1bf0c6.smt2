; A: assert (\result != null) => !this.contains(\result);
; B: assert (\result == null => this.size() == \old(this.size())) && (\result != null => (!this.contains(\result) && this.size() == \old(this.size()) - 1));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let ((?x3379 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2387 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let (($x623 (and $x2387 (= ?x3379 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x3182 (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true)))
 (let ((?x1288 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x100 (= ?x3379 ?x1288)))
 (let (($x919 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x3174 (and (=> $x919 $x100) (=> $x3182 $x623))))
 (let (($x717 (=> $x3182 $x2387)))
 (xor $x717 $x3174)))))))))))
(check-sat)
