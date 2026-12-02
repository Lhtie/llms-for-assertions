; A: assert ((\old(this.indexOf(\old(this.get(index)))) == index && \old(this.lastIndexOf(\old(this.get(index)))) == index) => !this.contains(\old(this.get(index))));
; B: assert ( \old(this.indexOf(\old(this.get(index)))) == index && \old(this.lastIndexOf(\old(this.get(index)))) == index ) => !this.contains(\old(this.get(index)));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_e8b5493f6d84cc864c48 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_4af6c65fdffb728224f9 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d8b42f6e4974f5542205 ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x1913 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x82 (not (s_e8b5493f6d84cc864c48 s_d82aaea33246aeac60c6 ?x1913))))
 (let (($x1389 (= (s_4af6c65fdffb728224f9 s_d82aaea33246aeac60c6 ?x1913) s_56d58c19e0e0d67b979a)))
 (let (($x122 (= (s_d8b42f6e4974f5542205 s_d82aaea33246aeac60c6 ?x1913) s_56d58c19e0e0d67b979a)))
 (let (($x3083 (and $x122 $x1389)))
 (let (($x2506 (=> $x3083 $x82)))
 (xor $x2506 $x2506))))))))
(check-sat)
