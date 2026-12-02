; A: assert (0 <= index && index <= \old(this.size())) => this.get(index).equals(element);
; B: assert (0 <= index && index <= \old(this.size())) => this.elementAt(index).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_967914ddc8087f8d75e3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2999 (s_3f9d4b916efcf28b397a (s_967914ddc8087f8d75e3 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let (($x3556 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x3555 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x3556)))
 (let (($x3408 (=> $x3555 $x2999)))
 (let (($x2163 (s_3f9d4b916efcf28b397a (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_b89776d22c730df59324)))
 (let (($x625 (=> $x3555 $x2163)))
 (xor $x625 $x3408))))))))
(check-sat)
