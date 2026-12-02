; A: assert (index >= 0 && index < this.size()) => \old(this.elementAt(index)).equals(\result);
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
 (let (($x3589 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a))))
 (let ((?x1819 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x3381 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1312 (and $x3381 (bvslt s_56d58c19e0e0d67b979a ?x1819))))
 (let (($x1791 (=> $x1312 $x3589)))
 (let (($x2650 (s_3f9d4b916efcf28b397a (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_c77e345f5816a540dc5c)))
 (let (($x2735 (=> $x1312 $x2650)))
 (xor $x2735 $x1791)))))))))
(check-sat)
