; A: assert !\old(this.contains(o)) => !\result;
; B: assert !\old(this.contains(o)) => !this.remove(o);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_23e5a597290634b00906 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(assert
 (let (($x1940 (not (s_23e5a597290634b00906 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054))))
 (let (($x732 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1960 (not $x732)))
 (let (($x800 (=> $x1960 $x1940)))
 (let (($x1216 (not s_c77e345f5816a540dc5c)))
 (let (($x1633 (=> $x1960 $x1216)))
 (xor $x1633 $x800))))))))
(check-sat)
