; A: assert index >= 0 && index < \old(this.size()) => \result.equals(\old(this.get(index)));
; B: assert (index >= 0 && index < this.size()) => \old(this.elementAt(index)).equals(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x711 (s_3f9d4b916efcf28b397a (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a) s_c77e345f5816a540dc5c)))
 (let ((?x2163 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2759 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1247 (=> (and $x2759 (bvslt s_56d58c19e0e0d67b979a ?x2163)) $x711)))
 (let (($x3182 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a))))
 (let ((?x685 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1553 (=> (and $x2759 (bvslt s_56d58c19e0e0d67b979a ?x685)) $x3182)))
 (xor $x1553 $x1247)))))))))
(check-sat)
