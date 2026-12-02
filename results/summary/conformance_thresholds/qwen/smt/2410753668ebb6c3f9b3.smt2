; A: assert (\old(this.contains(o)) => this.size() == \old(this.size()) - 1);
; B: assert \old(this.contains(o)) && this.remove(o) => \old(this.size()) == this.size() + 1;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_23e5a597290634b00906 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let ((?x1216 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x732 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x2155 (and $x732 (s_23e5a597290634b00906 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054))))
 (let (($x623 (=> $x2155 (= ?x1216 (bvadd (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x1614 (=> $x732 (= (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6) (bvsub ?x1216 (_ bv1 32))))))
 (xor $x1614 $x623)))))))
(check-sat)
