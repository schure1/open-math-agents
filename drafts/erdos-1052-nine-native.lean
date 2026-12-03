import «erdos-1052-nine-driver»

/-! # Nine-component exclusion with compiler-assisted evaluation

The root reduction and search soundness are ordinary Lean theorems. This module
uses the compiler for the large Boolean computation. Its printed axioms record
that additional trust dependency.
-/

namespace Erdos1052Nine

def replayExponent (a : ℕ) : Bool := replay nineRules 9 (nineRoot a)

theorem all_exponents_native : (List.range' 8 504).all replayExponent = true := by native_decide

theorem no_nine_odd_bases_native {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) :
    (oddBases n).card ≠ 9 := by
  intro hc
  obtain ⟨hlo,hhi⟩ := actual_binary_range hn hc
  have hm : n.factorization 2 ∈ List.range' 8 504 := List.mem_range'_1.mpr ⟨hlo,by omega⟩
  exact nine_replay_excludes hn hc rfl (List.all_eq_true.mp all_exponents_native _ hm)

#print axioms no_nine_odd_bases_native

end Erdos1052Nine

