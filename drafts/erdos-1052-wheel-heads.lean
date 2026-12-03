import «erdos-1052-nine-forced-choices»

/-! A wheel covering every possible odd prime-power head in an interval. -/

namespace Erdos1052Ten
open Erdos1052Nine

private def wheel : ℕ := 210
private def smallBases : Finset ℕ := {2, 3, 5, 7}
private def residues : List ℕ := (List.range wheel).filter fun n => decide (n.Coprime wheel)

def headRange (low hi : ℕ) : List ℕ :=
  let blocks := List.range' (low / wheel) (hi / wheel + 1 - low / wheel)
  if hi-low < 210 then
    let first := if low%2=0 then low+1 else low
    List.range' first ((hi+1-first)/2) 2
  else
    ((blocks.flatMap fun b => residues.map fun r => wheel*b+r).filter
        fun n => decide (low ≤ n ∧ n < hi)) ++
      ((powersBelow smallBases hi).filter fun n => decide (low ≤ n))

theorem mem_headRange {p e low hi : ℕ} (hp : p.Prime) (hodd : p≠2) (he : 0<e)
    (hlo : low≤p^e) (hhi : p^e<hi) : p^e∈headRange low hi := by
  unfold headRange
  dsimp only
  split
  · have ho := Nat.odd_iff.mp ((hp.odd_of_ne_two hodd).pow : Odd (p^e))
    split <;> simp only [List.mem_range'] <;>
      exact ⟨(p^e-low)/2, by omega, by omega⟩
  · by_cases hd : p ∣ wheel
    · have hmem : p∈smallBases := by
        have hh : p ∈ (210:ℕ).primeFactors :=
          Nat.mem_primeFactors.mpr ⟨hp, hd, by decide⟩
        have heq : (210:ℕ).primeFactors = smallBases := by decide +kernel
        rwa [heq] at hh
      exact List.mem_append_right _ (List.mem_filter.mpr
        ⟨mem_powersBelow hmem hp.two_le he hhi, decide_eq_true hlo⟩)
    · apply List.mem_append_left
      apply List.mem_filter.mpr
      refine ⟨?_, decide_eq_true ⟨hlo,hhi⟩⟩
      apply List.mem_flatMap.mpr
      refine ⟨p^e/wheel, List.mem_range'_1.mpr ⟨Nat.div_le_div_right hlo, ?_⟩, ?_⟩
      · have h : p^e/wheel ≤ hi/wheel := Nat.div_le_div_right hhi.le
        omega
      · apply List.mem_map.mpr
        refine ⟨p^e%wheel, List.mem_filter.mpr ⟨List.mem_range.mpr
          (Nat.mod_lt _ (by decide : 0<wheel)), ?_⟩, ?_⟩
        · apply decide_eq_true
          have hcop := ((Nat.Prime.coprime_iff_not_dvd hp).mpr hd).pow_left e
          change (p^e%wheel).gcd wheel = 1
          rw [← Nat.gcd_rec wheel (p^e)]
          exact hcop.symm
        · exact Nat.div_add_mod _ _

end Erdos1052Ten
