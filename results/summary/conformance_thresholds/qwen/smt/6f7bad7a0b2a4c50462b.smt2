; A: assert \forall int i; 0<=i && i<\old(this.size()); this.toArray()[i+1].equals(\old(this.get(i)));
; B: assert \forall int i; 0<=i && i<\old(this.size()); \result[i].equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8344c62b1d9fe610cebd ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_3f1a2453051f56a0050d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x633 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1194 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x1517 (s_3f9d4b916efcf28b397a (s_8344c62b1d9fe610cebd s_c77e345f5816a540dc5c bound_i_0) ?x1194)))
 (let (($x7 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x2113 (and $x7 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x2113 $x1517))))))
 ))
 (let (($x2470 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x1194 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 bound_i_0)))
 (let ((?x187 (s_3f1a2453051f56a0050d s_d82aaea33246aeac60c6)))
 (let (($x2016 (s_3f9d4b916efcf28b397a (s_8344c62b1d9fe610cebd ?x187 (bvadd bound_i_0 (_ bv1 32))) ?x1194)))
 (let (($x7 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x2113 (and $x7 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))))
 (=> $x2113 $x2016)))))))
 ))
 (xor $x2470 $x633))))
(check-sat)
