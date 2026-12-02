; A: assert this.find(element) == element;
; B: assert this.contains(element) => this.find(element).equals(element);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_88db046b33c63ed3a3fe ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x894 (s_88db046b33c63ed3a3fe s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x2697 (s_3f9d4b916efcf28b397a ?x894 s_b89776d22c730df59324)))
 (let (($x1612 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_b89776d22c730df59324)))
 (let (($x613 (=> $x1612 $x2697)))
 (let (($x2972 (= ?x894 s_b89776d22c730df59324)))
 (xor $x2972 $x613)))))))
(check-sat)
