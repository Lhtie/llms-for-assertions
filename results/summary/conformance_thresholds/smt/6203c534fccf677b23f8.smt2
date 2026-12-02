; A: assert \forall int i; 0 <= i && i <= index && i < this.size(); this.elementAt(i).equals(\old(this.elementAt(i)));
; B: assert \forall int i; 0 <= i && i <= index; this.elementAt(i).equals(\old(this.elementAt(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x3033 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x919 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 bound_i_0) (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1392 (bvsle bound_i_0 s_56d58c19e0e0d67b979a)))
 (let (($x1310 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x2665 (and $x1310 $x1392)))
 (=> $x2665 $x919))))))
 ))
 (let (($x2045 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x919 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 bound_i_0) (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x1392 (bvsle bound_i_0 s_56d58c19e0e0d67b979a)))
 (let (($x1310 (bvsle (_ bv0 32) bound_i_0)))
 (let (($x2665 (and $x1310 $x1392)))
 (=> (and $x2665 (bvslt bound_i_0 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))) $x919))))))
 ))
 (xor $x2045 $x3033))))
(check-sat)
