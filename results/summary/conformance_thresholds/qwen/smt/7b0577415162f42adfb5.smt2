; A: assert (\old(this.indexOf(\old(this.get(index))) == \old(this.lastIndexOf(\old(this.get(index))))) => !this.contains(\old(this.get(index))));
; B: assert !this.contains(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_4af6c65fdffb728224f9 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d8b42f6e4974f5542205 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1085 (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c)))
 (let (($x240 (not $x1085)))
 (let ((?x354 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x2559 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 ?x354))))
 (let (($x1614 (= (s_d8b42f6e4974f5542205 s_d82aaea33246aeac60c6 ?x354) (s_4af6c65fdffb728224f9 s_d82aaea33246aeac60c6 ?x354))))
 (let (($x1332 (=> $x1614 $x2559)))
 (xor $x1332 $x240))))))))
(check-sat)
