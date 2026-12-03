import «erdos-1052-ten-strong-driver»
import «erdos-1052-ten-extra-seeds»

/-! # Five ten-component slices using the extra prime certificates -/

namespace Erdos1052Ten
open Erdos1052Nine

def extraStrongReplay (a : ℕ) := replayWith a (tenRootHints a ∪ tenExtraHints a)

set_option maxHeartbeats 2000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

theorem extra_strong_slices_checked :
    [566,596,692,796,1004].all extraStrongReplay = true := by decide +kernel

theorem extra_strong_slices_excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 10) (ha : n.factorization 2 ∈ [566,596,692,796,1004]) : False :=
  strong_excludes hn hc rfl (List.all_eq_true.mp extra_strong_slices_checked _ ha)

#print axioms extra_strong_slices_excluded

end Erdos1052Ten
