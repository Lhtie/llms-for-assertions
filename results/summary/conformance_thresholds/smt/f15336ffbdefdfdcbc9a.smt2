; A: assert (index >= 0 && index < this.size()) => \result == \old(this.get(index));
; B: assert (0 <= index && index < \old(this.size())) => \result == \old(this.get(index));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_d3213d7059bb37055bdf ((_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_56d58c19e0e0d67b979a () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_f5349e96ee857a554d51 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let ((?x163 (s_d3213d7059bb37055bdf s_d82aaea33246aeac60c6 s_56d58c19e0e0d67b979a)))
 (let (($x1259 (= s_c77e345f5816a540dc5c ?x163)))
 (let ((?x1365 (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)))
 (let (($x180 (bvsle (_ bv0 32) s_56d58c19e0e0d67b979a)))
 (let (($x255 (=> (and $x180 (bvslt s_56d58c19e0e0d67b979a ?x1365)) $x1259)))
 (let ((?x85 (s_f5349e96ee857a554d51 s_d82aaea33246aeac60c6)))
 (let (($x2167 (=> (and $x180 (bvslt s_56d58c19e0e0d67b979a ?x85)) $x1259)))
 (xor $x2167 $x255)))))))))
(check-sat)
