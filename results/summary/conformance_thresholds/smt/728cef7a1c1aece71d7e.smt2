; A: assert (index <= \old(this.size())) => this.elementAt(index + 1).equals(obj);
; B: assert (index >= 0 && index <= \old(this.size())) => this.elementAt(index + 1).equals(obj);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c1fd710d48498510f1cf () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x728 (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 (bvadd s_56d58c19e0e0d67b979a (_ bv1 32)))))
 (let (($x3226 (s_3f9d4b916efcf28b397a ?x728 s_c1fd710d48498510f1cf)))
 (let (($x268 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1569 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x268)))
 (let (($x497 (=> $x1569 $x3226)))
 (let (($x854 (=> $x268 $x3226)))
 (xor $x854 $x497))))))))
(check-sat)
