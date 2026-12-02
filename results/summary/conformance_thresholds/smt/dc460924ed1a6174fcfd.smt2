; A: assert (index >= 0 && index < this.size() && role != null) => \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i)));
; B: assert (0 <= index && index < this.size() && role != null) => \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x646 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x331 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 s_56d58c19e0e0d67b979a)) $x331)))
 ))
 (let ((?x343 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x180 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x163 (and (and $x180 (bvslt s_56d58c19e0e0d67b979a ?x343)) (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true))))
 (let (($x1259 (=> $x163 $x646)))
 (xor $x1259 $x1259)))))))
(check-sat)
