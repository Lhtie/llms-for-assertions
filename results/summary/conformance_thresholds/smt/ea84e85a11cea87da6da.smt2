; A: assert (0 <= index && index <= \old(this.size())) => element==null && this.get(index)==null || this.get(index).equals(element);
; B: assert (0 <= index && index <= this.size()) => this.get(index).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1292 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x40 (s_3f9d4b916efcf28b397a ?x1292 s_b89776d22c730df59324)))
 (let (($x8 (bvsle s_56d58c19e0e0d67b979a (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6))))
 (let (($x10 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1288 (and $x10 $x8)))
 (let (($x5 (=> $x1288 $x40)))
 (let (($x23 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1287 (and $x10 $x23)))
 (let (($x16 (=> $x1287 (or (and (= (_ bv0 32) s_b89776d22c730df59324) (= (_ bv0 32) ?x1292)) $x40))))
 (xor $x16 $x5)))))))))))
(check-sat)
