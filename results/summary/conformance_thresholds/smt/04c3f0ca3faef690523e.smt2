; A: assert (index >= 0 && index <= \old(this.size())) => ((this.get(index) == null && obj == null) || this.get(index).equals(obj));
; B: assert (index >= 0 && index <= \old(this.size())) => ((this.get(index) == null && obj == null) || this.get(index).equals(obj));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1319 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x1392 (s_3f9d4b916efcf28b397a ?x1319 s_c1fd710d48498510f1cf)))
 (let (($x1856 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1134 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x1856)))
 (let (($x2523 (=> $x1134 (or (and (= (_ bv0 32) ?x1319) (= (_ bv0 32) s_c1fd710d48498510f1cf)) $x1392))))
 (xor $x2523 $x2523)))))))
(check-sat)
