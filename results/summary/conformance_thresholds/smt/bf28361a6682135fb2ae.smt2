; A: assert (\old(this.size()) >= 2) => \result.equals(\old(this.get(1)));
; B: assert (\old(this.size()) > 1) => \result.equals(\old(this.get(1)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1809 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 (_ bv1 32)))))
 (let (($x1365 (=> (bvslt (_ bv1 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x1809)))
 (let ((?x667 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1973 (bvsle (_ bv2 32) ?x667)))
 (let (($x891 (=> $x1973 $x1809)))
 (xor $x891 $x1365)))))))
(check-sat)
