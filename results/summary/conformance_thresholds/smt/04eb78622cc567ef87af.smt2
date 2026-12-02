; A: assert (index >= 0 && index <= \old(this.size())) => this.elementAt(index + 1).equals(obj);
; B: assert (index >= 0 && index < \old(this.size())) => this.get(index + 1).equals(obj);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1105 (bvadd s_56d58c19e0e0d67b979a (_ bv1 32))))
 (let (($x2650 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 ?x1105) s_c1fd710d48498510f1cf)))
 (let ((?x3285 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x545 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x713 (=> (and $x545 (bvslt s_56d58c19e0e0d67b979a ?x3285)) $x2650)))
 (let (($x3226 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 ?x1105) s_c1fd710d48498510f1cf)))
 (let (($x1569 (and $x545 (bvsle s_56d58c19e0e0d67b979a ?x3285))))
 (let (($x497 (=> $x1569 $x3226)))
 (xor $x497 $x713))))))))))
(check-sat)
