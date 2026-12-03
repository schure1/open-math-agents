import «erdos-1052-ten-narrow-driver»

/-! # The ten-component binary exponent 18 -/

namespace Erdos1052Ten
open Erdos1052Nine
set_option maxHeartbeats 2000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

theorem narrow_18 : narrowReplay 18 = true := by decide +kernel

theorem actual_binary_ne_18 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card=10) (ha : n.factorization 2=18) : False :=
  narrow_excludes hn hc ha narrow_18

#print axioms actual_binary_ne_18

end Erdos1052Ten
