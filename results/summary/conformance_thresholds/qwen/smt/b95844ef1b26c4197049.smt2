; A: assert !\old(this.isEmpty()) => \forall int i; 0 <= i && i < \old(this.size()) - 1; this.get(i).equals(\old(this.get(i)));
; B: assert !\old(this.isEmpty()) => \forall int i; 0<=i && i<\old(this.size())-1; this.get(i).equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x319 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x20 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0) (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x936 (bvslt bound_i_0 (bvsub (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32)))))
 (let (($x1545 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x1545 $x936) $x20)))))
 ))
 (let (($x901 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x319)))
 (xor $x901 $x901))))
(check-sat)
