; A: assert \result.equals(this);
; B: assert \result.equals(this);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(assert
 (let (($x2838 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c s_d82aaea33246aeac60c6)))
 (xor $x2838 $x2838)))
(check-sat)
