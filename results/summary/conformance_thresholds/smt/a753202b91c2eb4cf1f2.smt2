; A: assert (index >= 0 && index < \old(this.size())) => \result.equals(\old(this.get(index)));
; B: assert (0 <= index && index < this.size()) => \result.equals(\old(this.get(index)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x928 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a))))
 (let ((?x1265 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1623 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1638 (=> (and $x1623 (bvslt s_56d58c19e0e0d67b979a ?x1265)) $x928)))
 (let ((?x552 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1396 (=> (and $x1623 (bvslt s_56d58c19e0e0d67b979a ?x552)) $x928)))
 (xor $x1396 $x1638))))))))
(check-sat)
