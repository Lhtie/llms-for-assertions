; A: assert \forall int i; 0 <= i && i < this.size(); \result[i] == this.get(i);
; B: assert \forall int i; 0 <= i && i < \old(this.size()); \result[i].equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x819 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2370 (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c bound_i_0)))
 (let (($x2107 (s_3f9d4b916efcf28b397a ?x2370 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x2558 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x2558 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x2107)))))
 ))
 (let (($x1539 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2370 (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c bound_i_0)))
 (let (($x1703 (= ?x2370 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x2558 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x2558 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x1703)))))
 ))
 (xor $x1539 $x819))))
(check-sat)
