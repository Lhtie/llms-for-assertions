; A: assert \old(this.contains(o)) => this.remove(o);
; B: assert (\old(this.contains(o)) => \result == true) && (!\old(this.contains(o)) => \result == false);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_23e5a597290634b00906 ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x935 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x623 (not $x935)))
 (let (($x1706 (and (=> $x935 (= s_c77e345f5816a540dc5c true)) (=> $x623 (= s_c77e345f5816a540dc5c false)))))
 (let (($x645 (s_23e5a597290634b00906 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x448 (=> $x935 $x645)))
 (xor $x448 $x1706)))))))
(check-sat)
