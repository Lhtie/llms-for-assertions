; A: assert (0 <= index && index < \old(this.size())) => \result == element;
; B: assert (0 <= index && index < this.size()) => \result == element;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_b89776d22c730df59324 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x1696 (= s_c77e345f5816a540dc5c s_b89776d22c730df59324)))
 (let ((?x1076 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x1103 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x146 (=> (and $x1103 (bvslt s_56d58c19e0e0d67b979a ?x1076)) $x1696)))
 (let ((?x1424 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x1986 (=> (and $x1103 (bvslt s_56d58c19e0e0d67b979a ?x1424)) $x1696)))
 (xor $x1986 $x146))))))))
(check-sat)
