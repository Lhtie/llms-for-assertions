; A: assert index >= 0 && index < \old(this.size()) => \forall int i; index <= i && i < \old(this.size())-1; this.get(i).equals(\old(this.get(i+1)));
; B: assert index >= 0 && index < \old(this.size()) => \forall int i; index <= i && i < \old(this.size()) - 1; this.get(i).equals(\old(this.get(i + 1)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x478 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x841 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x651 (s_3f9d4b916efcf28b397a ?x841 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))))))
 (let (($x801 (bvslt bound_i_0 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1191 (bvsle s_56d58c19e0e0d67b979a bound_i_0)))
 (=> (and $x1191 $x801) $x651))))))
 ))
 (let ((?x1433 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1507 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x660 (=> (and $x1507 (bvslt s_56d58c19e0e0d67b979a ?x1433)) $x478)))
 (xor $x660 $x660))))))
(check-sat)
