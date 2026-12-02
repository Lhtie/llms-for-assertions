; A: assert \forall int i; i >= 0; this.get(i) == (\old(this.get(i)) && !set.get(i));
; B: assert \forall int i; i >= 0 && i < Math.max(\old(this.size()), set.size()); this.get(i) == (\old(this.get(i)) && !set.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_149d6d29f9efd87ba479 () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_9f45704b56cafba49d8d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_255328441ab06a790042 () (_ BitVec 32))
(assert
 (let (($x398 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x80 (and (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0) (not (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))))
 (let (($x242 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) $x80)))
 (let ((?x64 (s_9f45704b56cafba49d8d s_255328441ab06a790042 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (s_f5349e96ee857a554d51 s_149d6d29f9efd87ba479))))
 (let (($x1246 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1246 (bvslt bound_i_0 ?x64)) $x242))))))
 ))
 (let (($x1782 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x80 (and (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0) (not (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0)))))
 (let (($x242 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) $x80)))
 (let (($x1246 (bvsle (_ bv0 32) bound_i_0)))
 (=> $x1246 $x242)))))
 ))
 (xor $x1782 $x398))))
(check-sat)
