import «erdos-1052-nine-charged-root-table»
import «erdos-1052-nine-shallow-table»
import «erdos-1052-nine-depth-2»
import «erdos-1052-nine-depth-3»
import «erdos-1052-nine-depth-4»

/-! # Combined ordinary-kernel coverage for 402 nine-component binary exponents -/

namespace Erdos1052Nine

def shallowCovered : List ℕ :=
  chargedRootRows.map ChargedRootRow.a ++ shallowRootRows.map ShallowRow.a ++
  Depth2.exponents ++ Depth3.exponents ++ Depth4.exponents

def remainingAfterShallow : List ℕ :=
  (List.range' 8 504).filter fun a => !shallowCovered.contains a

theorem shallowCovered_count : shallowCovered.length=402 ∧ shallowCovered.Nodup := by
  decide +kernel

theorem remainingAfterShallow_count : remainingAfterShallow.length=102 := by decide +kernel

theorem actual_mem_remainingAfterShallow {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card=9) : n.factorization 2 ∈ remainingAfterShallow := by
  obtain ⟨hlo,hhi⟩ := actual_binary_range hn hc
  apply List.mem_filter.mpr
  refine ⟨List.mem_range'_1.mpr ⟨hlo,by omega⟩, ?_⟩
  have hnot : n.factorization 2 ∉ shallowCovered := by
    intro hm
    simp only [shallowCovered, List.mem_append, List.mem_map] at hm
    rcases hm with (((h₀ | h₁) | h₂) | h₃) | h₄
    · exact chargedRootRows_exclude hn hc h₀
    · exact shallowRootRows_exclude hn hc h₁
    · exact Depth2.excluded hn hc h₂
    · exact Depth3.excluded hn hc h₃
    · exact Depth4.excluded hn hc h₄
  simpa using hnot

#print axioms actual_mem_remainingAfterShallow

end Erdos1052Nine
