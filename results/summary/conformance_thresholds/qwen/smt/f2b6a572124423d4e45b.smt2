; A: assert (\result => this.size() == \old(this.size()) + 1) && (!\result => this.size() == \old(this.size()));
; B: assert \old(this.size()) + 1 == this.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let ((?x1466 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x930 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x2448 (bvadd ?x930 (_ bv1 32))))
 (let (($x886 (= ?x2448 ?x1466)))
 (let (($x1411 (and (=> s_c77e345f5816a540dc5c (= ?x1466 ?x2448)) (=> (not s_c77e345f5816a540dc5c) (= ?x1466 ?x930)))))
 (xor $x1411 $x886)))))))
(check-sat)
