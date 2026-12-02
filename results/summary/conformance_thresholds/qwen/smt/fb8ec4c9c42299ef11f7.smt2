; A: assert (\old(this.contains(o)) => \result == false) && (!\old(this.contains(o)) => \result == true);
; B: assert \old(this.contains(o)) => this.remove(o);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_23e5a597290634b00906 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x645 (s_23e5a597290634b00906 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x935 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x448 (=> $x935 $x645)))
 (let (($x1315 (and (=> $x935 (= s_c77e345f5816a540dc5c false)) (=> (not $x935) (= s_c77e345f5816a540dc5c true)))))
 (xor $x1315 $x448))))))
(check-sat)
