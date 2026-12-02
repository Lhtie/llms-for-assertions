; A: assert a != null => \result != null;
; B: assert (a != null && \forall int i; 0 <= i && i < this.size(); a.getClass().getComponentType().isInstance(this.get(i))) => \result != null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_30153499fb73bc8cfeff ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_14e86684d56b2812e22c ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_80119e8e16c8039afc55 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_a511d2f41bb6eea3345d () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x160 (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true)))
 (let (($x2851 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x583 (s_30153499fb73bc8cfeff (s_14e86684d56b2812e22c (s_80119e8e16c8039afc55 s_a511d2f41bb6eea3345d)) (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x704 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x704 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x583))))
 ))
 (let (($x2558 (and (distinct (_ bv0 32) s_a511d2f41bb6eea3345d) true)))
 (let (($x1623 (=> (and $x2558 $x2851) $x160)))
 (let (($x339 (=> $x2558 $x160)))
 (xor $x339 $x1623)))))))
(check-sat)
