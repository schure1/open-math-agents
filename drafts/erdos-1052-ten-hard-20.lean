import «erdos-1052-ten-twenty-branches»

/-! # Joining the bounded ten-component branches for the binary exponent 20 -/

namespace Erdos1052Ten
open Erdos1052Nine
set_option maxHeartbeats 2000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048
set_option Elab.async false

namespace Twenty

private def leafKeys := leafPaths.map (pathKey 20)
private def firstRules := cutRules baseRules leafKeys leaves_dead
private def first : List ℕ := [3,5,7,13,67]
private theorem first_check : pathRun 20 firstRules first=true := by decide +kernel
private theorem first_dead : (pathKey 20 first).Dead := keyDead_of_replay first_check
private def doneKeys := pathKey 20 first :: leafKeys
private theorem done_dead : ∀ k∈doneKeys, k.Dead := by
  intro k hk
  rcases List.mem_cons.mp hk with rfl | hh
  · exact first_dead
  · exact leaves_dead _ hh
private def rootRules := cutRules baseRules doneKeys done_dead
private theorem root_check : pathRun 20 rootRules []=true := by decide +kernel
theorem root_dead : (pathKey 20 []).Dead := keyDead_of_replay root_check

end Twenty

theorem actual_binary_ne_20 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card=10) (ha : n.factorization 2=20) : False := by
  obtain ⟨l,hlen,hf⟩ := actual_fits hn hc (by decide)
  rw [ha] at hf
  exact Twenty.root_dead l hlen hf

#print axioms actual_binary_ne_20

end Erdos1052Ten
