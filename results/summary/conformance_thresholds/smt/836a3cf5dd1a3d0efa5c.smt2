; A: assert (index >= 0 && index <= \old(this.size())) => ((element == null && this.get(index) == null) || this.get(index).equals(element));
; B: assert (0 <= index && index <= \old(this.size())) => (element == null && this.get(index) == null) || this.get(index).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x3620 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x2433 (s_3f9d4b916efcf28b397a ?x3620 s_b89776d22c730df59324)))
 (let (($x3506 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x1395 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x3506)))
 (let (($x1667 (=> $x1395 (or (and (= (_ bv0 32) s_b89776d22c730df59324) (= (_ bv0 32) ?x3620)) $x2433))))
 (xor $x1667 $x1667)))))))
(check-sat)
