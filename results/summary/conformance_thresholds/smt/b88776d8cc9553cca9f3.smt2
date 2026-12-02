; A: assert \forall int i; i>=0; this.get(i) == (\old(this.get(i)) || set.get(i));
; B: assert \forall int i; 0 <= i && i < Math.max(\old(this.length()), set.length()); this.get(i) == (\old(this.get(i)) || set.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_149d6d29f9efd87ba479 () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_9f45704b56cafba49d8d ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_98884a15d01e1ba75bb4 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_255328441ab06a790042 () (_ BitVec 32))
(assert
 (let (($x1222 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x166 (or (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0) (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0))))
 (let (($x2227 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) $x166)))
 (let ((?x2253 (s_9f45704b56cafba49d8d s_255328441ab06a790042 (s_98884a15d01e1ba75bb4 s_d82aaea33246aeac60c6) (s_cf68216e5a21759128e9 s_149d6d29f9efd87ba479))))
 (let (($x942 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x942 (bvslt bound_i_0 ?x2253)) $x2227))))))
 ))
 (let (($x965 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x166 (or (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0) (s_8db004a9c48f593d69e1 s_149d6d29f9efd87ba479 bound_i_0))))
 (let (($x2227 (= (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) $x166)))
 (let (($x942 (bvsle (_ bv0 32) bound_i_0)))
 (=> $x942 $x2227)))))
 ))
 (xor $x965 $x1222))))
(check-sat)
