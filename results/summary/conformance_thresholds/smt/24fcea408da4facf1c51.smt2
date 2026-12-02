; A: assert (i >= 0 && i < this.size() && this.hasIndex(i)) => \result == \old(this.unsafeGet(i));
; B: assert this.hasIndex(i) => \result.equals(\old(this.get(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bfc45f37650d62652e16 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d536047bd05872708bed ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_1d08344aa714a8c772bc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1687 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16))))
 (let (($x446 (s_d536047bd05872708bed s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16)))
 (let (($x163 (=> $x446 $x1687)))
 (let (($x651 (= s_c77e345f5816a540dc5c (s_1d08344aa714a8c772bc s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16))))
 (let ((?x892 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2885 (bvsle (_ bv0 32) s_bfc45f37650d62652e16)))
 (let (($x445 (=> (and (and $x2885 (bvslt s_bfc45f37650d62652e16 ?x892)) $x446) $x651)))
 (xor $x445 $x163)))))))))
(check-sat)
