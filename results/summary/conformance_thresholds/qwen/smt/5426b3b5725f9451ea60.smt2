; A: assert \old(this.contains(o)) => this.size() == \old(this.size()) - 1;
; B: assert \old(this.contains(o)) && \result => \old(this.size()) - 1 == this.size();
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(assert
 (let ((?x1524 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x2677 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x2125 (bvsub ?x2677 (_ bv1 32))))
 (let (($x1085 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x2650 (and $x1085 s_c77e345f5816a540dc5c)))
 (let (($x1932 (=> $x2650 (= ?x2125 ?x1524))))
 (let (($x1332 (=> $x1085 (= ?x1524 ?x2125))))
 (xor $x1332 $x1932)))))))))
(check-sat)
