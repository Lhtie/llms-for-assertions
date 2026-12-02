; A: assert !this.contains(\old(this.get(index))) || \old(this.indexOf(\old(this.get(index)))) != index;
; B: assert \old(this.contains(this.get(index))) && \old(this.indexOf(this.get(index))) == index && \old(this.lastIndexOf(this.get(index))) == index => !this.contains(\result);
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_4af6c65fdffb728224f9 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d8b42f6e4974f5542205 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(assert
 (let (($x118 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 s_c77e345f5816a540dc5c))))
 (let ((?x354 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x1017 (= (s_4af6c65fdffb728224f9 s_d82aaea33246aeac60c6 ?x354) s_56d58c19e0e0d67b979a)))
 (let ((?x1724 (s_d8b42f6e4974f5542205 s_d82aaea33246aeac60c6 ?x354)))
 (let (($x2159 (= ?x1724 s_56d58c19e0e0d67b979a)))
 (let (($x136 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 ?x354)))
 (let (($x238 (=> (and (and $x136 $x2159) $x1017) $x118)))
 (let (($x1247 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 ?x354))))
 (let (($x732 (or $x1247 (and (distinct ?x1724 s_56d58c19e0e0d67b979a) true))))
 (xor $x732 $x238)))))))))))
(check-sat)
