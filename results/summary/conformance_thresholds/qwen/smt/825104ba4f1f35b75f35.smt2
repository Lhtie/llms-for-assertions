; A: assert !\old(this.contains(e)) => \result && this.size() == \old(this.size());
; B: assert (\old(this.contains(e)) => (\result == false && this.size() == \old(this.size()))) && (!\old(this.contains(e)) => (\result == true && this.size() == \old(this.size()) + 1));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () Bool)
(declare-fun s_5f7c0ca96c37eeaa673b ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_0e232f9a67dcc3a77005 () (_ BitVec 32))
(assert
 (let ((?x187 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2316 (and (= s_c77e345f5816a540dc5c true) (= ?x187 (bvadd (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6) (_ bv1 32))))))
 (let (($x1848 (s_5f7c0ca96c37eeaa673b s_d82aaea33246aeac60c6 s_0e232f9a67dcc3a77005)))
 (let (($x116 (not $x1848)))
 (let ((?x688 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1978 (= ?x187 ?x688)))
 (let (($x2136 (and (=> $x1848 (and (= s_c77e345f5816a540dc5c false) $x1978)) (=> $x116 $x2316))))
 (let (($x146 (and s_c77e345f5816a540dc5c $x1978)))
 (let (($x2010 (=> $x116 $x146)))
 (xor $x2010 $x2136)))))))))))
(check-sat)
