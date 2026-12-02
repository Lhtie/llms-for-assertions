; A: assert \forall int i; i > 0 && i < word.length(); this.startsWith(word.substring(0, i));
; B: assert \forall int i; 0 < i && i <= word.length(); this.startsWith(word.substring(0, i));
; Uninterpreted observations; SAT is not a concrete Java witness.
; benchmark generated from python API
(set-info :status unknown)
(declare-fun s_dc927382f7134f4ef984 ((_ BitVec 32) (_ BitVec 32)) Bool)
(declare-fun s_bcdaac4ff8285d8bd0b0 ((_ BitVec 32) (_ BitVec 32) (_ BitVec 32)) (_ BitVec 32))
(declare-fun s_4d194b4ae3c7162c84dc () (_ BitVec 32))
(declare-fun s_d82aaea33246aeac60c6 () (_ BitVec 32))
(declare-fun s_cf68216e5a21759128e9 ((_ BitVec 32)) (_ BitVec 32))
(assert
 (let (($x194 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2580 (s_dc927382f7134f4ef984 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let ((?x3058 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc)))
 (let (($x492 (bvsle bound_i_0 ?x3058)))
 (let (($x2163 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x2163 $x492) $x2580))))))
 ))
 (let (($x2120 (forall ((bound_i_0 (_ BitVec 32)) )(let (($x2580 (s_dc927382f7134f4ef984 s_d82aaea33246aeac60c6 (s_bcdaac4ff8285d8bd0b0 s_4d194b4ae3c7162c84dc (_ bv0 32) bound_i_0))))
 (let (($x2163 (bvslt (_ bv0 32) bound_i_0)))
 (=> (and $x2163 (bvslt bound_i_0 (s_cf68216e5a21759128e9 s_4d194b4ae3c7162c84dc))) $x2580))))
 ))
 (xor $x2120 $x194))))
(check-sat)
