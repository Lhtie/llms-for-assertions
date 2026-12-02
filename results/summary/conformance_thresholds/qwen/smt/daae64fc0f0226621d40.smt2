; A: assert \old(this.get(index+1)).equals(\result);
; B: assert index + 1 < this.size() => \old(this.get(index + 1)).equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x2167 (bvadd s_56d58c19e0e0d67b979a (_ bv1 32))))
 (let (($x2677 (s_3f9d4b916efcf28b397a (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 ?x2167) s_c77e345f5816a540dc5c)))
 (let (($x2419 (=> (bvslt ?x2167 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)) $x2677)))
 (xor $x2677 $x2419)))))
(check-sat)
