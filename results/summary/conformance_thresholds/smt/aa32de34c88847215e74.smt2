; A: assert (0 <= index && index+1 < \old(this.size())) => \result.equals(\old(this.get(index+1)));
; B: assert (0 <= index && index < \old(this.size())) => \result.equals(\old(this.get(index + 1)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1424 (bvadd s_56d58c19e0e0d67b979a (_ bv1 32))))
 (let (($x1267 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 ?x1424))))
 (let ((?x1076 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x3320 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x2038 (=> (and $x3320 (bvslt s_56d58c19e0e0d67b979a ?x1076)) $x1267)))
 (let (($x1696 (=> (and $x3320 (bvslt ?x1424 ?x1076)) $x1267)))
 (xor $x1696 $x2038))))))))
(check-sat)
