; A: assert \forall int i; i >= 0 && i < \old(this.size()); this.get(i) == (\old(this.get(i)) && set.get(i));
; B: assert \forall int i; i >= 0; this.get(i) == (\old(this.get(i)) && \old(set.get(i)) );
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_149d6d29f9efd87ba479 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x398 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1832 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x40 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x189 (= $x40 (and $x1832 (s_d3213d7059bb37055bdf s_149d6d29f9efd87ba479 bound_i_0)))))
 (let (($x1246 (bvsle (_ bv0 32) bound_i_0)))
 (=> $x1246 $x189))))))
 ))
 (let (($x2290 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1832 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x40 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x633 (= $x40 (and $x1832 (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))))
 (let (($x1246 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1246 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x633))))))
 ))
 (xor $x2290 $x398))))
(check-sat)
