import «erdos-1052-nine-driver»

/-! # Additional Pocklington witnesses for expensive binary-exponent slices -/

namespace Erdos1052Nine
open PfA38771H3
set_option maxRecDepth 100000
set_option maxHeartbeats 2000000

private theorem ex2 : Nat.Prime 2 := by norm_num
private theorem ex3 : Nat.Prime 3 := by norm_num
private theorem ex5 : Nat.Prime 5 := by norm_num
private theorem ex11 : Nat.Prime 11 := by norm_num
private theorem ex19 : Nat.Prime 19 := by norm_num
private theorem ex29 : Nat.Prime 29 := by norm_num
private theorem ex31 : Nat.Prime 31 := by norm_num
private theorem ex53 : Nat.Prime 53 := by norm_num
private theorem ex71 : Nat.Prime 71 := by norm_num
private theorem ex79 : Nat.Prime 79 := by norm_num
private theorem ex103 : Nat.Prime 103 := by norm_num
private theorem ex109 : Nat.Prime 109 := by norm_num
private theorem ex113 : Nat.Prime 113 := by norm_num
private theorem ex137 : Nat.Prime 137 := by norm_num
private theorem ex163 : Nat.Prime 163 := by norm_num
private theorem ex173 : Nat.Prime 173 := by norm_num
private theorem ex239 : Nat.Prime 239 := by norm_num
private theorem ex277 : Nat.Prime 277 := by norm_num
private theorem ex281 : Nat.Prime 281 := by norm_num
private theorem ex307 : Nat.Prime 307 := by norm_num
private theorem ex379 : Nat.Prime 379 := by norm_num
private theorem ex397 : Nat.Prime 397 := by norm_num
private theorem ex683 : Nat.Prime 683 := by norm_num
private theorem ex1451 : Nat.Prime 1451 :=
  pock_of 1451 2 2 11 [(29, 1), (5, 2)]
    ⟨ex29, ex5, trivial⟩ (by decide +kernel)
private theorem ex1913 : Nat.Prime 1913 :=
  pock_of 1913 8 2 11 [(239, 1)]
    ⟨ex239, trivial⟩ (by decide +kernel)
private theorem ex2113 : Nat.Prime 2113 :=
  pock_of 2113 33 5 12 [(2, 6)]
    ⟨ex2, trivial⟩ (by decide +kernel)
private theorem ex4951 : Nat.Prime 4951 :=
  pock_of 4951 18 2 13 [(5, 2), (11, 1)]
    ⟨ex5, ex11, trivial⟩ (by decide +kernel)
private theorem ex6679 : Nat.Prime 6679 :=
  pock_of 6679 14 3 13 [(53, 1), (3, 2)]
    ⟨ex53, ex3, trivial⟩ (by decide +kernel)
private theorem ex7829 : Nat.Prime 7829 :=
  pock_of 7829 76 2 13 [(103, 1)]
    ⟨ex103, trivial⟩ (by decide +kernel)
private theorem ex8707 : Nat.Prime 8707 :=
  pock_of 8707 6 2 14 [(1451, 1)]
    ⟨ex1451, trivial⟩ (by decide +kernel)
private theorem ex9973 : Nat.Prime 9973 :=
  pock_of 9973 36 2 14 [(277, 1)]
    ⟨ex277, trivial⟩ (by decide +kernel)
private theorem ex26717 : Nat.Prime 26717 :=
  pock_of 26717 4 2 15 [(6679, 1)]
    ⟨ex6679, trivial⟩ (by decide +kernel)
private theorem ex31393 : Nat.Prime 31393 :=
  pock_of 31393 9 5 15 [(109, 1), (2, 5)]
    ⟨ex109, ex2, trivial⟩ (by decide +kernel)
private theorem ex65537 : Nat.Prime 65537 :=
  pock_of 65537 1 3 17 [(2, 16)]
    ⟨ex2, trivial⟩ (by decide +kernel)
private theorem ex69439 : Nat.Prime 69439 :=
  pock_of 69439 6 2 17 [(163, 1), (71, 1)]
    ⟨ex163, ex71, trivial⟩ (by decide +kernel)
private theorem ex229153 : Nat.Prime 229153 :=
  pock_of 229153 231 5 18 [(2, 5), (31, 1)]
    ⟨ex2, ex31, trivial⟩ (by decide +kernel)
private theorem ex1071241 : Nat.Prime 1071241 :=
  pock_of 1071241 120 2 21 [(113, 1), (79, 1)]
    ⟨ex113, ex79, trivial⟩ (by decide +kernel)
private theorem ex1416167 : Nat.Prime 1416167 :=
  pock_of 1416167 142 2 21 [(9973, 1)]
    ⟨ex9973, trivial⟩ (by decide +kernel)
private theorem ex1831987 : Nat.Prime 1831987 :=
  pock_of 1831987 234 2 21 [(7829, 1)]
    ⟨ex7829, trivial⟩ (by decide +kernel)
private theorem ex5304641 : Nat.Prime 5304641 :=
  pock_of 5304641 320 3 23 [(137, 1), (11, 2)]
    ⟨ex137, ex11, trivial⟩ (by decide +kernel)
private theorem ex11795239 : Nat.Prime 11795239 :=
  pock_of 11795239 1638 3 24 [(379, 1), (19, 1)]
    ⟨ex379, ex19, trivial⟩ (by decide +kernel)
private theorem ex119782433 : Nat.Prime 119782433 :=
  pock_of 119782433 2464 3 27 [(281, 1), (173, 1)]
    ⟨ex281, ex173, trivial⟩ (by decide +kernel)
private theorem ex231388057 : Nat.Prime 231388057 :=
  pock_of 231388057 216 2 28 [(1071241, 1)]
    ⟨ex1071241, trivial⟩ (by decide +kernel)
private theorem ex813402229 : Nat.Prime 813402229 :=
  pock_of 813402229 444 2 30 [(1831987, 1)]
    ⟨ex1831987, trivial⟩ (by decide +kernel)
private theorem ex2931542417 : Nat.Prime 2931542417 :=
  pock_of 2931542417 176 3 32 [(8707, 1), (1913, 1)]
    ⟨ex8707, ex1913, trivial⟩ (by decide +kernel)
private theorem ex43872038849 : Nat.Prime 43872038849 :=
  pock_of 43872038849 28864 3 36 [(4951, 1), (307, 1)]
    ⟨ex4951, ex307, trivial⟩ (by decide +kernel)
private theorem ex39654649898881 : Nat.Prime 39654649898881 :=
  pock_of 39654649898881 3361920 2 46 [(11795239, 1)]
    ⟨ex11795239, trivial⟩ (by decide +kernel)
private theorem ex2523228945996153559 : Nat.Prime 2523228945996153559 :=
  pock_of 2523228945996153559 98814 2 62 [(813402229, 1), (31393, 1)]
    ⟨ex813402229, ex31393, trivial⟩ (by decide +kernel)
private theorem ex19602880710043505617 : Nat.Prime 19602880710043505617 :=
  pock_of 19602880710043505617 518104944 3 65 [(1416167, 1), (26717, 1)]
    ⟨ex1416167, ex26717, trivial⟩ (by decide +kernel)
private theorem ex25342605037666235678081 : Nat.Prime 25342605037666235678081 :=
  pock_of 25342605037666235678081 1577272960 3 75 [(231388057, 1), (69439, 1)]
    ⟨ex231388057, ex69439, trivial⟩ (by decide +kernel)
private theorem ex406910649418155548474076559 : Nat.Prime 406910649418155548474076559 :=
  pock_of 406910649418155548474076559 10261360280718 2 89 [(39654649898881, 1)]
    ⟨ex39654649898881, trivial⟩ (by decide +kernel)
private theorem ex4126631533969610752526181761 : Nat.Prime 4126631533969610752526181761 :=
  pock_of 4126631533969610752526181761 1635456640 3 92 [(2523228945996153559, 1)]
    ⟨ex2523228945996153559, trivial⟩ (by decide +kernel)
private theorem ex1035817877926014488587133818491976759389034764353 : Nat.Prime 1035817877926014488587133818491976759389034764353 :=
  pock_of 1035817877926014488587133818491976759389034764353 2545565910863079867328 3 160 [(406910649418155548474076559, 1)]
    ⟨ex406910649418155548474076559, trivial⟩ (by decide +kernel)
private theorem ex8634347730786151573123090429372562600645891723927646583482687395339003768803707512734187494061649643499761 : Nat.Prime 8634347730786151573123090429372562600645891723927646583482687395339003768803707512734187494061649643499761 :=
  pock_of 8634347730786151573123090429372562600645891723927646583482687395339003768803707512734187494061649643499761 12279299576171639560282468576975978066999300498321680 3 352 [(43872038849, 1), (2931542417, 1), (119782433, 1), (5304641, 1), (229153, 1), (65537, 1), (2113, 1), (683, 1), (397, 1)]
    ⟨ex43872038849, ex2931542417, ex119782433, ex5304641, ex229153, ex65537, ex2113, ex683, ex397, trivial⟩ (by decide +kernel)

private theorem ex199 : Nat.Prime 199 := by norm_num
private theorem ex257 : Nat.Prime 257 := by norm_num
private theorem ex659 : Nat.Prime 659 := by norm_num
private theorem ex827 : Nat.Prime 827 := by norm_num
private theorem ex226697 : Nat.Prime 226697 :=
  pock_of 226697 344 2 18 [(659, 1)]
    ⟨ex659, trivial⟩ (by decide +kernel)
private theorem ex15140717 : Nat.Prime 15140717 :=
  pock_of 15140717 92 2 24 [(827, 1), (199, 1)]
    ⟨ex827, ex199, trivial⟩ (by decide +kernel)
private theorem ex3391520609 : Nat.Prime 3391520609 :=
  pock_of 3391520609 224 2 32 [(15140717, 1)]
    ⟨ex15140717, trivial⟩ (by decide +kernel)
private theorem ex53807065687951 : Nat.Prime 53807065687951 :=
  pock_of 53807065687951 923550 2 46 [(226697, 1), (257, 1)]
    ⟨ex226697, ex257, trivial⟩ (by decide +kernel)
private theorem ex6088464580318019 : Nat.Prime 6088464580318019 :=
  pock_of 6088464580318019 1795202 2 53 [(3391520609, 1)]
    ⟨ex3391520609, trivial⟩ (by decide +kernel)
private theorem ex17242531691460629809 : Nat.Prime 17242531691460629809 :=
  pock_of 17242531691460629809 2832 2 64 [(6088464580318019, 1)]
    ⟨ex6088464580318019, trivial⟩ (by decide +kernel)
private theorem ex1614314787081310005237817 : Nat.Prime 1614314787081310005237817 :=
  pock_of 1614314787081310005237817 93624 2 81 [(17242531691460629809, 1)]
    ⟨ex17242531691460629809, trivial⟩ (by decide +kernel)
private theorem ex692709477974487648734443327 : Nat.Prime 692709477974487648734443327 :=
  pock_of 692709477974487648734443327 12873950086626 2 90 [(53807065687951, 1)]
    ⟨ex53807065687951, trivial⟩ (by decide +kernel)
private theorem ex349621839326921795694385454593 : Nat.Prime 349621839326921795694385454593 :=
  pock_of 349621839326921795694385454593 216576 3 99 [(1614314787081310005237817, 1)]
    ⟨ex1614314787081310005237817, trivial⟩ (by decide +kernel)
private theorem ex14767689550320172808742174828062347720350769 : Nat.Prime 14767689550320172808742174828062347720350769 :=
  pock_of 14767689550320172808742174828062347720350769 21318734649771984 3 144 [(692709477974487648734443327, 1)]
    ⟨ex692709477974487648734443327, trivial⟩ (by decide +kernel)

def extraSeed : ℕ → Option {p : ℕ // p.Prime}
  | 332 => some ⟨14767689550320172808742174828062347720350769, ex14767689550320172808742174828062347720350769⟩
  | 384 => some ⟨349621839326921795694385454593, ex349621839326921795694385454593⟩
  | 292 => some ⟨19602880710043505617, ex19602880710043505617⟩
  | 356 => some ⟨8634347730786151573123090429372562600645891723927646583482687395339003768803707512734187494061649643499761, ex8634347730786151573123090429372562600645891723927646583482687395339003768803707512734187494061649643499761⟩
  | 404 => some ⟨4126631533969610752526181761, ex4126631533969610752526181761⟩
  | 472 => some ⟨25342605037666235678081, ex25342605037666235678081⟩
  | 488 => some ⟨1035817877926014488587133818491976759389034764353, ex1035817877926014488587133818491976759389034764353⟩
  | _ => none

def extraNineRoot (a : ℕ) : SearchState :=
  let base := nineRoot a
  { base with hints := (extraSeed a).elim base.hints (fun p => insert p base.hints) }

theorem extra_replay_excludes {n a : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (ha : n.factorization 2 = a)
    (cert : replay nineRules 9 (extraNineRoot a) = true) : False := by
  obtain ⟨l,hlen,hl⟩ := actual_nine_fits hn hc
  rw [ha] at hl
  exact replay_sound cert hlen hl

end Erdos1052Nine

