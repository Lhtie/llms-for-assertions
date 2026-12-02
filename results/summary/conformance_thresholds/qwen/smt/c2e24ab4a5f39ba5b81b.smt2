; A: assert \result == null || \result.equals(this.last());
; B: assert \result == null || \result == this.last();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_56ae8ced57dc95782910 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x2089 (s_56ae8ced57dc95782910 s_d82aaea33246aeac60c6)))
 (let (($x304 (= s_c77e345f5816a540dc5c ?x2089)))
 (let (($x1621 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x2408 (or $x1621 $x304)))
 (let (($x930 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x2089)))
 (let (($x587 (or $x1621 $x930)))
 (xor $x587 $x2408))))))))
(check-sat)
