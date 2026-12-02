; A: assert !\old(this.contains(o)) => !this.remove(o);
; B: assert \old(this.contains(o)) => this.remove(o);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_23e5a597290634b00906 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x190 (s_23e5a597290634b00906 s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x732 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054)))
 (let (($x1087 (=> $x732 $x190)))
 (let (($x1940 (not $x190)))
 (let (($x1960 (not $x732)))
 (let (($x800 (=> $x1960 $x1940)))
 (xor $x800 $x1087))))))))
(check-sat)
