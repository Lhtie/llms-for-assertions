; A: assert (0 <= index && index < \old(this.size())) => this.elementAt(index).equals(element);
; B: assert (index >= 0 && index < \old(this.size())) => this.get(index).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1072 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let ((?x820 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x3381 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1267 (and $x3381 (bvslt s_56d58c19e0e0d67b979a ?x820))))
 (let (($x1973 (=> $x1267 $x1072)))
 (let (($x2506 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let (($x1803 (=> $x1267 $x2506)))
 (xor $x1803 $x1973)))))))))
(check-sat)
