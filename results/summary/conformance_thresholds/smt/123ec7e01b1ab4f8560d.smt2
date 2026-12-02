; A: assert (0 <= index && index <= \old(this.size())) => this.get(index + 1).equals(element);
; B: assert (index >= 0 && index <= \old(this.size())) => this.get(index + 1).equals(\old(this.get(index)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_8db004a9c48f593d69e1 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(assert
 (let ((?x1024 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let ((?x2016 (s_8db004a9c48f593d69e1 s_d82aaea33246aeac60c6 (bvadd s_56d58c19e0e0d67b979a (_ bv1 32)))))
 (let (($x3398 (bvsle s_56d58c19e0e0d67b979a (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6))))
 (let (($x2561 (and (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a) $x3398)))
 (let (($x2942 (=> $x2561 (s_3f9d4b916efcf28b397a ?x2016 ?x1024))))
 (let (($x2429 (=> $x2561 (s_3f9d4b916efcf28b397a ?x2016 s_b89776d22c730df59324))))
 (xor $x2429 $x2942))))))))
(check-sat)
