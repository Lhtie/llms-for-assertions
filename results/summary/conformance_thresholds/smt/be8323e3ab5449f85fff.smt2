; A: assert (0 <= index && index < this.size()) => \result.equals(\old(this.get(0)));
; B: assert (0 <= index && index < this.size()) => \result.equals(\old(this.get(0)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(assert
 (let (($x253 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (_ bv0 32)))))
 (let ((?x773 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x828 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2236 (=> (and $x828 (bvslt s_56d58c19e0e0d67b979a ?x773)) $x253)))
 (xor $x2236 $x2236))))))
(check-sat)
