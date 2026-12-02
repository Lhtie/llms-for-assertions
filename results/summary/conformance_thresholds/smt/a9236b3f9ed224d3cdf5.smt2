; A: assert !\old(this.isEmpty()) => \old(this.getFirst()).equals(\result);
; B: assert (\old(this.size()) > 0) => \result.equals(\old(this.getFirst()));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_3f9d4b916efcf28b397a ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_822c8437bb3330518f51 ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(assert
 (let ((?x1265 (s_822c8437bb3330518f51 s_d82aaea33246aeac60c6)))
 (let (($x2708 (s_3f9d4b916efcf28b397a s_c77e345f5816a540dc5c ?x1265)))
 (let (($x694 (=> (bvslt (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x2708)))
 (let (($x2530 (s_3f9d4b916efcf28b397a ?x1265 s_c77e345f5816a540dc5c)))
 (let (($x704 (=> (not (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)) $x2530)))
 (xor $x704 $x694)))))))
(check-sat)
