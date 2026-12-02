; A: assert (0 <= index && index < this.size()) => \result.equals(\old(this.elementAt(index)));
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
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1640 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a))))
 (let ((?x3620 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x665 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2163 (and $x665 (bvslt s_56d58c19e0e0d67b979a ?x3620))))
 (let (($x3556 (=> $x2163 $x1640)))
 (let (($x1011 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a))))
 (let (($x3506 (=> $x2163 $x1011)))
 (xor $x3506 $x3556)))))))))
(check-sat)
