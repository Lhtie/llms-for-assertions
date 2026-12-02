; A: assert (0 <= index && index <= \old(this.size())) => this.get(index).equals(element);
; B: assert (index >= 0 && index <= \old(this.size())) => ((element == null && this.get(index) == null) || this.get(index).equals(element));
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
 (let ((?x1076 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x2297 (s_3f9d4b916efcf28b397a ?x1076 s_b89776d22c730df59324)))
 (let (($x860 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x2708 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x860)))
 (let (($x2862 (=> $x2708 (or (and (= (_ bv0 32) s_b89776d22c730df59324) (= (_ bv0 32) ?x1076)) $x2297))))
 (let (($x1057 (=> $x2708 $x2297)))
 (xor $x1057 $x2862))))))))
(check-sat)
