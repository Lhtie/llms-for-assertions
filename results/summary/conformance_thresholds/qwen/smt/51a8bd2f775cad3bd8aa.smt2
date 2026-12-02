; A: assert !\old(this.contains(o)) => !\result;
; B: assert \old(this.contains(o)) => \result;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x935 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1706 (=> $x935 s_c77e345f5816a540dc5c)))
 (let (($x571 (not s_c77e345f5816a540dc5c)))
 (let (($x623 (not $x935)))
 (let (($x1524 (=> $x623 $x571)))
 (xor $x1524 $x1706)))))))
(check-sat)
