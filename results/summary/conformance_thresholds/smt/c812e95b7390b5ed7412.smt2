; A: assert \forall int i; 0 <= i && i <= index; this.elementAt(i).equals(\old(this.elementAt(i)));
; B: assert index >= 0 && index < \old(this.size()) => \forall int i; 0 <= i && i <= index; this.elementAt(i).equals(\old(this.elementAt(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x3110 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x1736 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 bound_i_0) (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 bound_i_0))))
 (let (($x407 (and (bvsle (_ bv0 32) bound_i_0) (bvsle bound_i_0 s_56d58c19e0e0d67b979a))))
 (=> $x407 $x1736))))
 ))
 (let ((?x3285 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x545 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x239 (=> (and $x545 (bvslt s_56d58c19e0e0d67b979a ?x3285)) $x3110)))
 (xor $x3110 $x239))))))
(check-sat)
