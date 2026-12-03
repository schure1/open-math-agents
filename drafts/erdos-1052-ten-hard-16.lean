import «erdos-1052-ten-sixteen-kernel»

/-! # The ten-component binary exponent 16 -/

namespace Erdos1052Ten
open Erdos1052Nine

theorem actual_binary_ne_16 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card=10) (ha : n.factorization 2=16) : False := by
  obtain ⟨l,hlen,hf⟩ := actual_fits hn hc (by decide)
  rw [ha] at hf
  exact Sixteen.root_dead l hlen hf

#print axioms actual_binary_ne_16

end Erdos1052Ten
