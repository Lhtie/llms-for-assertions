; A: assert !\old(this.isEmpty()) => \forall int i; 0 <= i && i < this.size(); this.get(i).equals(\old(this.get(i+1)));
; B: assert (\old(this.size() > 0)) => \forall int i; 0 <= i && i < this.size(); this.get(i).equals(\old(this.get(i + 1)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let (($x510 (forall ((bound_i_0 (_ BitVec 32)) )(let ((?x2371 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 bound_i_0)))
 (let (($x3251 (s_3f9d4b916efcf28b397a ?x2371 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (bvadd bound_i_0 (_ bv1 32))))))
 (let (($x84 (bvsle (_ bv0 32) bound_i_0)))
 (=> (and $x84 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x3251)))))
 ))
 (let (($x240 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x510)))
 (let (($x2409 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x510)))
 (xor $x2409 $x240)))))
(check-sat)
