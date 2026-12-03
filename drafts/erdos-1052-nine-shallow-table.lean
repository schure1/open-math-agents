import «erdos-1052-nine-shallow»

/-! # Kernel checks for 55 exponent slices with one branching level -/

namespace Erdos1052Nine

set_option maxRecDepth 100000
set_option maxHeartbeats 50000000

def shallowRootRows : List ShallowRow := [
  ⟨51, 6⟩,
  ⟨63, 6⟩,
  ⟨72, 4⟩,
  ⟨75, 5⟩,
  ⟨77, 5⟩,
  ⟨81, 5⟩,
  ⟨83, 4⟩,
  ⟨91, 4⟩,
  ⟨99, 5⟩,
  ⟨110, 4⟩,
  ⟨111, 4⟩,
  ⟨112, 4⟩,
  ⟨117, 6⟩,
  ⟨123, 4⟩,
  ⟨129, 6⟩,
  ⟨134, 4⟩,
  ⟨141, 4⟩,
  ⟨142, 4⟩,
  ⟨147, 4⟩,
  ⟨159, 6⟩,
  ⟨166, 4⟩,
  ⟨171, 6⟩,
  ⟨177, 4⟩,
  ⟨193, 4⟩,
  ⟨200, 4⟩,
  ⟨203, 5⟩,
  ⟨207, 6⟩,
  ⟨213, 4⟩,
  ⟨232, 4⟩,
  ⟨247, 4⟩,
  ⟨262, 4⟩,
  ⟨267, 4⟩,
  ⟨278, 4⟩,
  ⟨287, 5⟩,
  ⟨304, 4⟩,
  ⟨319, 4⟩,
  ⟨326, 4⟩,
  ⟨329, 5⟩,
  ⟨341, 4⟩,
  ⟨351, 5⟩,
  ⟨352, 4⟩,
  ⟨387, 5⟩,
  ⟨393, 6⟩,
  ⟨394, 4⟩,
  ⟨408, 4⟩,
  ⟨447, 6⟩,
  ⟨453, 4⟩,
  ⟨469, 4⟩,
  ⟨471, 4⟩,
  ⟨477, 5⟩,
  ⟨483, 5⟩,
  ⟨493, 4⟩,
  ⟨502, 4⟩,
  ⟨507, 6⟩,
  ⟨511, 4⟩]

theorem shallowRootRows_checked : shallowRootRows.all ShallowRow.check = true := by
  decide +kernel

theorem shallowRootRows_exclude {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (hit : ∃ r ∈ shallowRootRows, r.a = n.factorization 2) :
    False := actual_excluded_by_shallow_table _ shallowRootRows_checked hn hc hit

#print axioms shallowRootRows_exclude

end Erdos1052Nine
