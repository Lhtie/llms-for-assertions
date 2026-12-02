; A: assert \old(this.size()) == 0 => \result == null;
; B: assert \old(this.isEmpty()) => \result == null;
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_c77e345f5816a540dc5c () (_ BitVec 32))
(declare-fun s_da09c4d0b41056e139db ((_ BitVec 32)) Bool)
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_6ee662ae1630c7b16a0d ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x2842 (= (_ bv0 32) s_c77e345f5816a540dc5c)))
 (let (($x862 (s_da09c4d0b41056e139db s_d82aaea33246aeac60c6)))
 (let (($x771 (=> $x862 $x2842)))
 (let (($x1306 (=> (= (_ bv0 32) (s_6ee662ae1630c7b16a0d s_d82aaea33246aeac60c6)) $x2842)))
 (xor $x1306 $x771))))))
(check-sat)
