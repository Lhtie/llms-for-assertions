; A: assert (\old(0 <= index && index < this.size()) && role != null) => \forall int i; index < i && i < this.size(); this.get(i).equals(\old(this.get(i)));
; B: assert (0 <= index && index < this.size() && role != null) => \forall int i; index < i && i < this.size(); this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_976f8a972b3e6d6f6e0c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x265 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x679 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1075 (and (bvslt s_56d58c19e0e0d67b979a bound_i_0) (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))))
 (=> $x1075 $x679))))
 ))
 (let (($x2438 (and (distinct (_ bv0 32) s_976f8a972b3e6d6f6e0c) true)))
 (let ((?x911 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x850 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1035 (=> (and (and $x850 (bvslt s_56d58c19e0e0d67b979a ?x911)) $x2438) $x265)))
 (let ((?x227 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1085 (=> (and (and $x850 (bvslt s_56d58c19e0e0d67b979a ?x227)) $x2438) $x265)))
 (xor $x1085 $x1035)))))))))
(check-sat)
