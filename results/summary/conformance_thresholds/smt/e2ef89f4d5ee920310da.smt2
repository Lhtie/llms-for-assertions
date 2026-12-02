; A: assert (0 <= index && index <= \old(this.size())) => this.contains(obj);
; B: assert (index >= 0 && index <= \old(this.size())) => this.contains(obj);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x3191 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c1fd710d48498510f1cf)))
 (let (($x3423 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1014 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x3423)))
 (let (($x2085 (=> $x1014 $x3191)))
 (xor $x2085 $x2085))))))
(check-sat)
