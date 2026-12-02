; A: assert (index >= 0 && index < this.size()) => \forall int i; i > index && i < this.size(); this.elementAt(i).equals(\old(this.elementAt(i)));
; B: assert (0 <= index && index < this.size()) => \forall int i; i > index && i < \old(this.size()); this.elementAt(i).equals(\old(this.elementAt(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x3506 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x518 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 bound_i_0) (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x3408 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x3408 (bvslt bound_i_0 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))) $x518))))
 ))
 (let ((?x3620 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x665 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2163 (and $x665 (bvslt s_56d58c19e0e0d67b979a ?x3620))))
 (let (($x1947 (=> $x2163 $x3506)))
 (let (($x895 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x518 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 bound_i_0) (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x3408 (bvsgt bound_i_0 s_56d58c19e0e0d67b979a)))
 (=> (and $x3408 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x518))))
 ))
 (let (($x245 (=> $x2163 $x895)))
 (xor $x245 $x1947)))))))))
(check-sat)
