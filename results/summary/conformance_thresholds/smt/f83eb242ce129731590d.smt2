; A: assert this.hasIndex(i) => \result.equals(\old(this.get(i)));
; B: assert \old(this.hasIndex(i)) => \result.equals(\old(this.unsafeGet(i)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_1d08344aa714a8c772bc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bfc45f37650d62652e16 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_c1dae7442a2c056210b3 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d536047bd05872708bed ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x270 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_1d08344aa714a8c772bc s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16))))
 (let (($x2749 (s_c1dae7442a2c056210b3 s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16)))
 (let (($x2730 (=> $x2749 $x270)))
 (let (($x2557 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16))))
 (let (($x2371 (s_d536047bd05872708bed s_d82aaea33246aeac60c6 s_bfc45f37650d62652e16)))
 (let (($x1339 (=> $x2371 $x2557)))
 (xor $x1339 $x2730))))))))
(check-sat)
