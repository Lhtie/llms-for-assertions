; A: assert (0 <= index && index < \old(this.size())-1) => \result.equals(\old(this.get(index + 1)));
; B: assert (0 <= index && index < \old(this.size())) => \result.equals(\old(this.elementAt(index + 1)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_4fb3734853afd51862c3 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1105 (bvadd s_56d58c19e0e0d67b979a (_ bv1 32))))
 (let (($x529 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_4fb3734853afd51862c3 s_d82aaea33246aeac60c6 ?x1105))))
 (let ((?x3285 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x545 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x1048 (=> (and $x545 (bvslt s_56d58c19e0e0d67b979a ?x3285)) $x529)))
 (let (($x2741 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 ?x1105))))
 (let (($x1696 (=> (and $x545 (bvslt s_56d58c19e0e0d67b979a (bvsub ?x3285 (_ bv1 32)))) $x2741)))
 (xor $x1696 $x1048)))))))))
(check-sat)
