import «erdos-1052-nine-components»
import «erdos-1052-greedy-prefix»
import Mathlib.Data.Multiset.Sort

/-! # The sorted list of the genuine nine odd components -/

namespace Erdos1052Nine

theorem actual_sorted_nine {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) :
    ∃ l : List ℕ, l.Pairwise (· ≤ ·) ∧ (∀ x ∈ l, 0 < x) ∧ l.length = 9 ∧
      (2^(n.factorization 2)+1)*(l.map (·+1)).prod = 2^(n.factorization 2+1)*l.prod := by
  let w := (oddBases n).val.map (component n)
  let l := w.sort (·≤·)
  have hl : (l:Multiset ℕ)=w := Multiset.sort_eq _ _
  refine ⟨l,Multiset.pairwise_sort _ _,?_,?_,?_⟩
  · intro x hx
    have hw : x∈w := (Multiset.mem_sort (·≤·)).mp hx
    obtain ⟨p,hp,rfl⟩ := Multiset.mem_map.mp hw
    exact pow_pos (Nat.prime_of_mem_primeFactors (Finset.mem_erase.mp hp).2).pos _
  · simpa [l,w] using hc
  · have hp : l.prod = ∏ p ∈ oddBases n, component n p := by
      have := congrArg Multiset.prod hl
      simpa only [Multiset.prod_coe, w, Finset.prod_map_val] using this
    have hpp : (l.map (·+1)).prod = ∏ p ∈ oddBases n, (1+component n p) := by
      have h := congrArg (fun m : Multiset ℕ => (m.map (·+1)).prod) hl
      simpa only [Multiset.map_coe, Multiset.prod_coe, w, Multiset.map_map,
        Function.comp_def, Nat.add_comm _ 1, Finset.prod_map_val] using h
    rw [hp,hpp]
    exact (actual_balance hn hc).2

theorem actual_binary_range {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) : 8 ≤ n.factorization 2 ∧ n.factorization 2 ≤ 511 := by
  obtain ⟨l,horder,hpos,hlen,hbal⟩ := actual_sorted_nine hn hc
  have hlo := oddBases_card_le_succ_binary hn
  exact ⟨by omega,Erdos1052Bound.nine_list_binary_le l horder hpos hlen hbal⟩

#print axioms actual_binary_range

end Erdos1052Nine

