; A: assert (0 <= index && index <= \old(this.size())) => this.contains(element);
; B: assert (index >= 0 && index <= \old(this.size())) => this.contains(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x1283 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x23 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1287 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x23)))
 (let (($x1288 (=> $x1287 $x1283)))
 (xor $x1288 $x1288))))))
(check-sat)
