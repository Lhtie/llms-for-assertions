; A: assert (index >= 0 && index < this.size()) => \result.equals(element);
; B: assert (0 <= index && index < this.size()) => \result == element;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x2720 (= s_c77e345f5816a540dc5c s_b89776d22c730df59324)))
 (let ((?x180 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x545 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x820 (and $x545 (bvslt s_56d58c19e0e0d67b979a ?x180))))
 (let (($x1973 (=> $x820 $x2720)))
 (let (($x713 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c s_b89776d22c730df59324)))
 (let (($x3187 (=> $x820 $x713)))
 (xor $x3187 $x1973)))))))))
(check-sat)
