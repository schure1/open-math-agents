import «erdos-1052-ten-bridge»
import «erdos-1052-ten-extra-seeds»

/-! # Two complete ten-component slices with Fermat-number seeds -/

namespace Erdos1052Ten
open Erdos1052Nine

def extraRoot (a : ℕ) : SearchState :=
  ⟨2^a+1,2^(a+1),3,1,tenRootHints a ∪ tenExtraHints a⟩

theorem extra_replay_excludes {n a : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 10) (ha : n.factorization 2 = a)
    (cert : replay nineRules 10 (extraRoot a) = true) : False := by
  obtain ⟨l,hlen,hf⟩ := actual_fits hn hc (by decide)
  rw [ha] at hf
  exact replay_sound cert hlen hf

set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

theorem fermat_slices_checked :
    [256,512].all (fun a => replay nineRules 10 (extraRoot a)) = true := by decide +kernel

theorem fermat_slices_excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 10) (ha : n.factorization 2 ∈ [256,512]) : False :=
  extra_replay_excludes hn hc rfl (List.all_eq_true.mp fermat_slices_checked _ ha)

#print axioms fermat_slices_excluded

end Erdos1052Ten
