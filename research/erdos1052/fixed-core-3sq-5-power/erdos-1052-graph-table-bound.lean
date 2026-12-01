import «erdos-1052-leaf-table-link»
import Mathlib.Tactic.Positivity

/-! The finite contribution and the large uncharged tails in one graph bound. -/

namespace Erdos1052FixedCore

open Finset
open scoped BigOperators

/-- The uncharged leaves above the cutoff, whose products are estimated by the tails. -/
def largeFreeLeaves (cfg : CapConfig) (leaves : Finset ℕ) : Finset ℕ :=
  (leaves.filter fun p => ¬p ≤ cfg.cutoff).filter fun p => costs cfg p = (0, 0)

private theorem sum_map_toList (s : Finset ℕ) (f : ℕ → ℕ) :
    (s.toList.map f).sum = ∑ i ∈ s, f i := by
  rw [← List.sum_toFinset f (Finset.nodup_toList s), Finset.toList_toFinset]

/-- The exact tables bound the product of the small leaves and the charged large leaves.
A separate bound for the uncharged large leaves supplies the remaining factor. -/
theorem leaf_caps_le_tables {cfg : CapConfig} {leaves : Finset ℕ}
    (hc : 0 < cfg.cutoff)
    (hsmall : ∀ p ∈ leaves, p ≤ cfg.cutoff → SmallAdmittedLeaf cfg p)
    (hthree : (∑ p ∈ leaves, (costs cfg p).1) ≤ cfg.remainingThree)
    (hfive : (∑ p ∈ leaves, (costs cfg p).2) ≤ cfg.remainingFive.getD 0)
    (hdisabled : cfg.exceptions.isSome ∧ cfg.remainingFive.isNone →
      ∀ p ∈ leaves, cfg.cutoff < p → costs cfg p = (0, 0))
    (exterior : ℕ → ℚ)
    (hext0 : ∀ p ∈ leaves, cfg.cutoff < p → 0 ≤ exterior p)
    (hext : ∀ p ∈ leaves, cfg.cutoff < p → costs cfg p ≠ (0, 0) →
      exterior p ≤ outsideCap cfg)
    (htail : (∏ p ∈ largeFreeLeaves cfg leaves, exterior p) ≤
      mersenneTail cfg * (if cfg.remainingFive.isNone then nonMersenneTail cfg else 1)) :
    (∏ p ∈ leaves, if p ≤ cfg.cutoff then pathBound cfg p else exterior p) ≤
      ((tableFreeLeaves cfg).map (pathBound cfg)).prod * knapsack cfg (tableOptions cfg) *
        (mersenneTail cfg * (if cfg.remainingFive.isNone then nonMersenneTail cfg else 1)) := by
  classical
  let small := leaves.filter fun p => p ≤ cfg.cutoff
  let large := leaves.filter fun p => ¬p ≤ cfg.cutoff
  let smallCharged := small.filter fun p => costs cfg p ≠ (0, 0)
  let largeCharged := large.filter fun p => costs cfg p ≠ (0, 0)
  let extra := largeCharged.toList.map fun p => (costs cfg p, outsideCap cfg)
  have hsmallSub : small ⊆ leaves := filter_subset _ _
  have hlargeSub : large ⊆ leaves := filter_subset _ _
  have hscSub : smallCharged ⊆ leaves := (filter_subset _ _).trans hsmallSub
  have hlcSub : largeCharged ⊆ leaves := (filter_subset _ _).trans hlargeSub
  have hlcAbove (p : ℕ) (hp : p ∈ largeCharged) : cfg.cutoff < p :=
    lt_of_not_ge (mem_filter.mp (mem_filter.mp hp).1).2
  have hfreeSub : largeFreeLeaves cfg leaves ⊆ large := filter_subset _ _
  have hdis : Disjoint smallCharged largeCharged := by
    apply Finset.disjoint_left.mpr
    intro p hp hq
    exact ((mem_filter.mp (mem_filter.mp hq).1).2) ((mem_filter.mp (mem_filter.mp hp).1).2)
  have hbudget (f : (ℕ × ℕ) → ℕ) :
      (((selectedSmallOptions cfg small ++ extra).map fun o => f o.1).sum) ≤
        ∑ p ∈ leaves, f (costs cfg p) := by
    change ((smallCharged.toList.map (smallOption cfg) ++ extra).map fun o => f o.1).sum ≤ _
    simp only [List.map_append, List.sum_append, List.map_map, Function.comp_def, smallOption,
      extra]
    rw [sum_map_toList, sum_map_toList, ← Finset.sum_union hdis]
    exact Finset.sum_le_sum_of_subset (Finset.union_subset hscSub hlcSub)
  have hfit : LeafPacking.Fits (LeafPacking.cost (selectedSmallOptions cfg small ++ extra))
      (graphBudget cfg) :=
    ⟨(hbudget Prod.fst).trans hthree, (hbudget Prod.snd).trans hfive⟩
  have hExtraFit : LeafPacking.Fits (LeafPacking.cost extra) (graphBudget cfg) := by
    constructor
    · exact (Nat.le_add_left _ _).trans (by simpa [LeafPacking.cost] using hfit.1)
    · exact (Nat.le_add_left _ _).trans (by simpa [LeafPacking.cost] using hfit.2)
  have hExtraRow : ∀ row ∈ extra, row.1 ≠ (0, 0) ∧ row.2 = outsideCap cfg := by
    intro row hr
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hr
    exact ⟨(Finset.mem_filter.mp (Finset.mem_toList.mp hp)).2, rfl⟩
  have hExtraDisabled : cfg.exceptions.isSome ∧ cfg.remainingFive.isNone → extra = [] := by
    intro hd
    have hz : largeCharged = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro p hp
      exact (Finset.mem_filter.mp hp).2 (hdisabled hd p (hlcSub hp) (hlcAbove p hp))
    simp [extra, hz]
  have hExtraTable := outside_entries_subperm cfg extra hExtraFit hExtraRow hExtraDisabled
  have hExtra0 (row : LeafPacking.LeafOption) (hr : row ∈ extra) : 0 ≤ row.2 := by
    rw [(hExtraRow row hr).2]
    unfold outsideCap
    positivity
  have hsmallTable := small_leaf_product_le_tables hc
    (fun p hp => hsmall p (hsmallSub hp) (mem_filter.mp hp).2) extra hExtraTable hExtra0 hfit
  have hchargedProd : (∏ p ∈ largeCharged, exterior p) ≤ LeafPacking.prize extra := by
    have hh : LeafPacking.prize extra = ∏ p ∈ largeCharged, outsideCap cfg := by
      simp only [LeafPacking.prize, extra, List.map_map, Function.comp_def]
      exact (List.prod_toFinset _ (Finset.nodup_toList largeCharged)).symm.trans
        (by rw [Finset.toList_toFinset])
    rw [hh]
    exact Finset.prod_le_prod
      (fun p hp => hext0 p (hlcSub hp) (hlcAbove p hp))
      (fun p hp => hext p (hlcSub hp) (hlcAbove p hp) (mem_filter.mp hp).2)
  let cap p := if p ≤ cfg.cutoff then pathBound cfg p else exterior p
  have hsmallProd : (∏ p ∈ small, cap p) = ∏ p ∈ small, pathBound cfg p :=
    Finset.prod_congr rfl fun p hp => if_pos ((mem_filter.mp hp).2)
  have hlargeProd : (∏ p ∈ large, cap p) = ∏ p ∈ large, exterior p :=
    Finset.prod_congr rfl fun p hp => if_neg ((mem_filter.mp hp).2)
  have hlargeSplit : (∏ p ∈ largeCharged, exterior p) *
      (∏ p ∈ largeFreeLeaves cfg leaves, exterior p) = ∏ p ∈ large, exterior p :=
    Finset.prod_filter_not_mul_prod_filter large (fun p => costs cfg p = (0, 0)) exterior
  have hsplit : (∏ p ∈ leaves, cap p) =
      (∏ p ∈ small, pathBound cfg p) * (∏ p ∈ largeCharged, exterior p) *
        (∏ p ∈ largeFreeLeaves cfg leaves, exterior p) := by
    rw [← Finset.prod_filter_mul_prod_filter_not leaves (fun p => p ≤ cfg.cutoff) cap]
    change (∏ p ∈ small, cap p) * (∏ p ∈ large, cap p) = _
    rw [hsmallProd, hlargeProd, ← hlargeSplit, mul_assoc]
  have hsmall0 : (0 : ℚ) ≤ ∏ p ∈ small, pathBound cfg p :=
    Finset.prod_nonneg fun p _ => zero_le_one.trans (one_le_pathBound hc p)
  have hFree0 : (0 : ℚ) ≤ ∏ p ∈ largeFreeLeaves cfg leaves, exterior p := by
    apply Finset.prod_nonneg
    intro p hp
    exact hext0 p (hlargeSub (hfreeSub hp)) (lt_of_not_ge (mem_filter.mp (hfreeSub hp)).2)
  have hTable0 : (0 : ℚ) ≤
      ((tableFreeLeaves cfg).map (pathBound cfg)).prod * knapsack cfg (tableOptions cfg) := by
    apply le_trans (b := _ * LeafPacking.prize extra) _ hsmallTable
    apply mul_nonneg hsmall0
    unfold LeafPacking.prize
    exact List.prod_nonneg (by
      intro x hx
      obtain ⟨row, hr, rfl⟩ := List.mem_map.mp hx
      exact hExtra0 row hr)
  change (∏ p ∈ leaves, cap p) ≤ _
  rw [hsplit]
  exact (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hchargedProd hsmall0) hFree0).trans
    (mul_le_mul hsmallTable htail hFree0 hTable0)

#print axioms leaf_caps_le_tables

end Erdos1052FixedCore
