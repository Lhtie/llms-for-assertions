; A: assert (\old(this.contains(o)) && this.remove(o)) => this.size() == \old(this.size()) - 1;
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
(declare-fun s_23e5a597290634b00906 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x420 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let ((?x79 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let ((?x590 (bvsub ?x79 (_ bv1 32))))
 (let (($x1374 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1692 (and $x1374 s_c77e345f5816a540dc5c)))
 (let (($x2713 (=> $x1692 (= ?x590 ?x420))))
 (let (($x1247 (and $x1374 (s_23e5a597290634b00906 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054))))
 (let (($x232 (=> $x1247 (= ?x420 ?x590))))
 (xor $x232 $x2713))))))))))
(check-sat)
