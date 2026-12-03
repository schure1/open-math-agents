import «erdos-1052-nine-driver»

/-! # All nine-component tails at binary exponent sixteen -/

namespace Erdos1052Nine

set_option maxRecDepth 500000 in
set_option maxHeartbeats 1000000000 in
theorem replay_at_sixteen : replay nineRules 9 (nineRoot 16) = true := by decide +kernel

theorem actual_binary_ne_sixteen {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) : n.factorization 2 ≠ 16 :=
  fun ha => nine_replay_excludes hn hc ha replay_at_sixteen

#print axioms actual_binary_ne_sixteen

end Erdos1052Nine
