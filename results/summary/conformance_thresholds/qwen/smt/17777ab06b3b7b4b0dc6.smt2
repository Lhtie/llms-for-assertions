; A: assert index >= 0 && index < \old(this.size()) => \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i)));
; B: assert index >= 0 && index < this.size() => \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x8 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x93 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 s_56d58c19e0e0d67b979a)) $x93)))
 ))
 (let ((?x15 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x24 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x46 (=> (and $x24 (bvslt s_56d58c19e0e0d67b979a ?x15)) $x8)))
 (let ((?x7 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x103 (=> (and $x24 (bvslt s_56d58c19e0e0d67b979a ?x7)) $x8)))
 (xor $x103 $x46))))))))
(check-sat)
