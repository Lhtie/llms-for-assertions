; A: assert \result != null => \result.equals(\old(this.last()));
; B: assert (\result != null) => \result.equals(\old(this.last()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_948384e10758afbbbeb9 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x1168 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c (s_948384e10758afbbbeb9 s_d82aaea33246aeac60c6))))
 (let (($x2317 (=> (and (distinct (_ bv0 32) s_c77e345f5816a540dc5c) true) $x1168)))
 (xor $x2317 $x2317))))
(check-sat)
