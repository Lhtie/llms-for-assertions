; A: assert (o != null && !\old(this.contains(o))) => !\result;
; B: assert o != null && !\old(this.contains(o)) => \result == false;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_64aec5de4e4d136c0054 () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(assert
 (let (($x67 (not (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_64aec5de4e4d136c0054))))
 (let (($x1960 (and (and (distinct (_ bv0 32) s_64aec5de4e4d136c0054) true) $x67)))
 (let (($x304 (=> $x1960 (= s_c77e345f5816a540dc5c false))))
 (let (($x1316 (not s_c77e345f5816a540dc5c)))
 (let (($x1546 (=> $x1960 $x1316)))
 (xor $x1546 $x304)))))))
(check-sat)
