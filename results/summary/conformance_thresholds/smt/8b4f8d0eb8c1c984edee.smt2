; A: assert \forall int i; 0 <= i && i < this.size() - 1; this.get(i).equals(\result[i + 1]);
; B: assert \forall int i; 0 <= i && i < this.size() - 1; \result[i+1].equals(this.get(i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x3033 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1645 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let ((?x2650 (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c (bvadd bound_i_0 (_ bv1 32)))))
 (let (($x1392 (bvslt bound_i_0 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2682 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x2783 (and $x2682 $x1392)))
 (=> $x2783 (s_3f9d4b916efcf28b397a ?x2650 ?x1645))))))))
 ))
 (let (($x2260 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2650 (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c (bvadd bound_i_0 (_ bv1 32)))))
 (let ((?x1645 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1392 (bvslt bound_i_0 (bvsub (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x2682 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x2783 (and $x2682 $x1392)))
 (=> $x2783 (s_3f9d4b916efcf28b397a ?x1645 ?x2650))))))))
 ))
 (xor $x2260 $x3033))))
(check-sat)
