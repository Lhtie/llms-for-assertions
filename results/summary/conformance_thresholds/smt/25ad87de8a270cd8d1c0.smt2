; A: assert prefix != null && \result.size() == this.countPrefix(prefix);
; B: assert prefix != null => \result.size() == this.countPrefix(prefix);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_bb5d503709a9a8f40bcc ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_bd4033ab1f5c777cef17 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x1122 (= (s_f5349e96ee857a554d51 s_c77e345f5816a540dc5c) (s_bb5d503709a9a8f40bcc s_d82aaea33246aeac60c6 s_bd4033ab1f5c777cef17))))
 (let (($x1020 (and (distinct (_ bv0 32) s_bd4033ab1f5c777cef17) true)))
 (let (($x1513 (=> $x1020 $x1122)))
 (let (($x1405 (and $x1020 $x1122)))
 (xor $x1405 $x1513))))))
(check-sat)
