; A: assert \forall int i; 0<=i && i<index; this.get(i).equals(\old(this.get(i)));
; B: assert index >= 0 && index < \old(this.size()) => \forall int i; 0 <= i && i < index; this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1912 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x56 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (=> (and (bvsle (_ bv0 32) bound_i_0) (bvslt bound_i_0 s_56d58c19e0e0d67b979a)) $x56)))
 ))
 (let ((?x388 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1954 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1945 (=> (and $x1954 (bvslt s_56d58c19e0e0d67b979a ?x388)) $x1912)))
 (xor $x1912 $x1945))))))
(check-sat)
