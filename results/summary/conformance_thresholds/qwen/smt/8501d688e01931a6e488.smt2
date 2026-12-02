; A: assert \result.equals(\old(this.get(index)));
; B: assert \old(this.get(index)).equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let ((?x1873 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x644 (s_3f9d4b916efcf28b397a ?x1873 s_c77e345f5816a540dc5c)))
 (let (($x66 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x1873)))
 (xor $x66 $x644)))))
(check-sat)
