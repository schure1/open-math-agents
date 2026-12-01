import «erdos-1052-child-paths»
import «erdos-1052-finite-certificate»
import «erdos-1052-leaf-packing»
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.List
import Mathlib.Algebra.Order.Ring.Rat

/-!
The small leaves of an actual graph occur in the finite table. The charged
entries may be supplemented with a list of certified above-cutoff options.
-/

namespace Erdos1052FixedCore

open Finset
open scoped BigOperators

/-- Local hypotheses ensuring a prime label is enumerated as a small leaf. -/
def SmallAdmittedLeaf (cfg : CapConfig) (p : ℕ) : Prop :=
  p ≤ cfg.cutoff ∧ eligible cfg p = true ∧ simpleChildren p = []

theorem mem_tableFreeLeaves {cfg : CapConfig} {p : ℕ} :
    p ∈ tableFreeLeaves cfg ↔ SmallAdmittedLeaf cfg p ∧ costs cfg p = (0, 0) := by
  simp [tableFreeLeaves, vertices, SmallAdmittedLeaf, and_assoc, and_left_comm, and_comm]

theorem mem_tableChargedLeaves {cfg : CapConfig} {p : ℕ} :
    p ∈ tableChargedLeaves cfg ↔ SmallAdmittedLeaf cfg p ∧ costs cfg p ≠ (0, 0) := by
  simp [tableChargedLeaves, vertices, SmallAdmittedLeaf, and_assoc, and_left_comm, and_comm]

private theorem tableFree_nodup (cfg : CapConfig) : (tableFreeLeaves cfg).Nodup := by
  unfold tableFreeLeaves vertices
  exact (((List.nodup_range).filter _).filter _).filter _

/-- The charged small leaves recorded with their exact table costs and caps. -/
noncomputable def selectedSmallOptions (cfg : CapConfig) (leaves : Finset ℕ) :
    List LeafPacking.LeafOption :=
  ((leaves.filter fun p => costs cfg p ≠ (0, 0)).toList).map (smallOption cfg)

theorem selectedSmall_subperm {cfg : CapConfig} {leaves : Finset ℕ}
    (hsmall : ∀ p ∈ leaves, SmallAdmittedLeaf cfg p) :
    (selectedSmallOptions cfg leaves).Subperm
      ((tableChargedLeaves cfg).map (smallOption cfg)) := by
  classical
  let charged := leaves.filter fun p => costs cfg p ≠ (0, 0)
  have hsub : charged.toList ⊆ tableChargedLeaves cfg := by
    intro p hp
    have h := Finset.mem_filter.mp (Finset.mem_toList.mp hp)
    exact mem_tableChargedLeaves.mpr ⟨hsmall p h.1, h.2⟩
  obtain ⟨ordered, hperm, hlist⟩ := (Finset.nodup_toList charged).subperm hsub
  exact ⟨ordered.map (smallOption cfg), hperm.map _, hlist.map _⟩

theorem knapsack_eq_tabulated (cfg : CapConfig) (options : List LeafPacking.LeafOption) :
    knapsack cfg options = LeafPacking.tabulated (graphBudget cfg) options := rfl

/-- Small leaves, jointly with any admitted extra charged entries, are bounded by the
two finite tables without using any large-leaf estimates. -/
theorem small_leaf_product_le_tables {cfg : CapConfig} {leaves : Finset ℕ}
    (hc : 0 < cfg.cutoff) (hsmall : ∀ p ∈ leaves, SmallAdmittedLeaf cfg p)
    (extra : List LeafPacking.LeafOption) (hextra : extra.Subperm (omittedOptions cfg))
    (hextra_pos : ∀ row ∈ extra, 0 ≤ row.2)
    (hfit : LeafPacking.Fits (LeafPacking.cost (selectedSmallOptions cfg leaves ++ extra))
      (graphBudget cfg)) :
    (∏ p ∈ leaves, pathBound cfg p) * LeafPacking.prize extra ≤
      ((tableFreeLeaves cfg).map (pathBound cfg)).prod * knapsack cfg (tableOptions cfg) := by
  classical
  let free := leaves.filter fun p => costs cfg p = (0, 0)
  let charged := leaves.filter fun p => costs cfg p ≠ (0, 0)
  have hfree : free ⊆ (tableFreeLeaves cfg).toFinset := by
    intro p hp
    obtain ⟨hpL, hp0⟩ := Finset.mem_filter.mp hp
    exact List.mem_toFinset.mpr (mem_tableFreeLeaves.mpr ⟨hsmall p hpL, hp0⟩)
  have hfree_prod : (∏ p ∈ free, pathBound cfg p) ≤
      ((tableFreeLeaves cfg).map (pathBound cfg)).prod := by
    rw [← List.prod_toFinset (pathBound cfg) (tableFree_nodup cfg)]
    exact Finset.prod_mono_set_of_one_le (one_le_pathBound hc) hfree
  have hcharged_prod : LeafPacking.prize (selectedSmallOptions cfg leaves) =
      ∏ p ∈ charged, pathBound cfg p := by
    simp only [selectedSmallOptions, LeafPacking.prize, List.map_map]
    exact (List.prod_toFinset (pathBound cfg) (Finset.nodup_toList charged)).symm.trans
      (by rw [Finset.toList_toFinset])
  have hpos : ∀ row ∈ selectedSmallOptions cfg leaves ++ extra, 0 ≤ row.2 := by
    intro row hm
    rcases List.mem_append.mp hm with h | h
    · obtain ⟨p, _, rfl⟩ := List.mem_map.mp h
      exact zero_le_one.trans (one_le_pathBound hc p)
    · exact hextra_pos row h
  have hsub := (selectedSmall_subperm hsmall).append hextra
  have hpack := LeafPacking.prize_le_tabulated_of_subperm hsub (graphBudget cfg) hfit hpos
  have hprize_append : LeafPacking.prize (selectedSmallOptions cfg leaves ++ extra) =
      LeafPacking.prize (selectedSmallOptions cfg leaves) * LeafPacking.prize extra := by
    simp [LeafPacking.prize]
  rw [hprize_append, hcharged_prod, ← knapsack_eq_tabulated] at hpack
  change _ ≤ knapsack cfg (tableOptions cfg) at hpack
  have hpartition : (∏ p ∈ free, pathBound cfg p) * (∏ p ∈ charged, pathBound cfg p) =
      ∏ p ∈ leaves, pathBound cfg p :=
    Finset.prod_filter_mul_prod_filter_not leaves (fun p => costs cfg p = (0, 0)) _
  rw [← hpartition, mul_assoc]
  have hcharged0 : (0 : ℚ) ≤ (∏ p ∈ charged, pathBound cfg p) * LeafPacking.prize extra := by
    apply mul_nonneg
    · exact Finset.prod_nonneg fun p _ => zero_le_one.trans (one_le_pathBound hc p)
    · unfold LeafPacking.prize
      apply List.prod_nonneg
      intro x hx
      obtain ⟨row, hrow, rfl⟩ := List.mem_map.mp hx
      exact hextra_pos row hrow
  have hfree0 : (0 : ℚ) ≤ ((tableFreeLeaves cfg).map (pathBound cfg)).prod := by
    apply List.prod_nonneg
    intro x hx
    obtain ⟨p, _, rfl⟩ := List.mem_map.mp hx
    exact zero_le_one.trans (one_le_pathBound hc p)
  exact mul_le_mul hfree_prod hpack hcharged0 hfree0

private theorem count_mul_le_sum {α : Type*} [BEq α] [LawfulBEq α] (xs : List α) (a : α)
    (w : α → ℕ) : xs.count a * w a ≤ (xs.map w).sum := by
  classical
  induction xs with
  | nil => simp
  | cons b rest ih =>
    by_cases h : b = a
    · subst b
      simp [Nat.add_mul]
      omega
    · simp [h]
      omega

private theorem count_flatMap_ge {α γ : Type*} [BEq γ] (row : γ) (values : α → List γ)
    {keys : List α} {key : α} (hkey : key ∈ keys) :
    (values key).count row ≤ (keys.flatMap values).count row := by
  induction keys with
  | nil => simp at hkey
  | cons k rest ih =>
    rw [List.flatMap_cons, List.count_append]
    rcases List.mem_cons.mp hkey with rfl | hkey'
    · exact Nat.le_add_right _ _
    · exact (ih hkey').trans (Nat.le_add_left _ _)

private theorem count_le_omittedCopies (cfg : CapConfig) (extra : List LeafPacking.LeafOption)
    (hfit : LeafPacking.Fits (LeafPacking.cost extra) (graphBudget cfg))
    (row : LeafPacking.LeafOption) (hpos : row.1 ≠ (0, 0)) :
    extra.count row ≤ omittedCopies cfg row.1 := by
  have hthree := (count_mul_le_sum extra row (fun p => p.1.1)).trans hfit.1
  have hfive := (count_mul_le_sum extra row (fun p => p.1.2)).trans hfit.2
  change extra.count row * row.1.1 ≤ cfg.remainingThree at hthree
  change extra.count row * row.1.2 ≤ cfg.remainingFive.getD 0 at hfive
  unfold omittedCopies
  apply le_min
  · by_cases h : row.1.1 = 0
    · rw [if_pos h]
      have hv : 1 ≤ row.1.2 := by
        by_contra hn
        exact hpos (Prod.ext h (by omega))
      exact (Nat.le_mul_of_pos_right _ (by omega : 0 < row.1.2)).trans hfive
    · rw [if_neg h]
      exact (Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero h)).mpr hthree
  · by_cases h : row.1.2 = 0
    · rw [if_pos h]
      have hv : 1 ≤ row.1.1 := by
        by_contra hn
        exact hpos (Prod.ext (by omega) h)
      exact (Nat.le_mul_of_pos_right _ (by omega : 0 < row.1.1)).trans hthree
    · rw [if_neg h]
      exact (Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero h)).mpr hfive

/-- All eligible positive-cost outside entries fit among the enumerated copies.
Multiplicity is counted by cost so coincident rows cannot spend a budget twice. -/
theorem outside_entries_subperm (cfg : CapConfig) (extra : List LeafPacking.LeafOption)
    (hfit : LeafPacking.Fits (LeafPacking.cost extra) (graphBudget cfg))
    (hrow : ∀ row ∈ extra, row.1 ≠ (0, 0) ∧ row.2 = outsideCap cfg)
    (hdisabled : cfg.exceptions.isSome ∧ cfg.remainingFive.isNone → extra = []) :
    extra.Subperm (omittedOptions cfg) := by
  by_cases h : cfg.exceptions.isSome ∧ cfg.remainingFive.isNone
  · rw [hdisabled h]
    exact List.nil_subperm
  refine List.subperm_ext_iff.mpr ?_
  intro row hm
  obtain ⟨hr, hrval⟩ := hrow row hm
  have hthree := (count_mul_le_sum extra row (fun p => p.1.1)).trans hfit.1
  have hfive := (count_mul_le_sum extra row (fun p => p.1.2)).trans hfit.2
  have hn : 1 ≤ extra.count row := by
    exact Nat.pos_of_ne_zero (fun h0 => (List.count_eq_zero.mp h0) hm)
  have hbudget : LeafPacking.Fits row.1 (graphBudget cfg) := by
    exact ⟨(Nat.le_mul_of_pos_left _ hn).trans hthree,
      (Nat.le_mul_of_pos_left _ hn).trans hfive⟩
  let keys := (LeafPacking.states (graphBudget cfg)).filter (· ≠ (0, 0))
  have hkey : row.1 ∈ keys := by
    rcases row with ⟨⟨u, v⟩, x⟩
    simp only [keys, List.mem_filter, decide_eq_true_eq]
    exact ⟨by simpa [LeafPacking.states, LeafPacking.Fits] using hbudget, hr⟩
  let values := fun c : ℕ × ℕ => List.replicate (omittedCopies cfg c) (c, outsideCap cfg)
  have hv : (values row.1).count row = omittedCopies cfg row.1 := by
    rcases row with ⟨c, x⟩
    simp [values, ← hrval]
  calc
    _ ≤ omittedCopies cfg row.1 := count_le_omittedCopies cfg extra hfit row hr
    _ = (values row.1).count row := hv.symm
    _ ≤ (omittedOptions cfg).count row := by
      unfold omittedOptions
      rw [if_neg h]
      exact count_flatMap_ge row values hkey

#print axioms small_leaf_product_le_tables
#print axioms outside_entries_subperm

end Erdos1052FixedCore
