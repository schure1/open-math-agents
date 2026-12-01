import «erdos-1052-completion-eligibility»
import «erdos-1052-graph-table-bound»
import «erdos-1052-large-leaf-tails»
import Mathlib.Tactic.Positivity

/-! The bound from an actual completion to the rational graph certificate. -/

namespace Erdos1052FixedCore

open Finset Erdos1052ChildPaths
open scoped BigOperators

private theorem prime_gt_five {p : ℕ} (hp : SimplePrime p) : 5 < p := by
  have hp2 := hp.1.two_le
  have hp4 : p ≠ 4 := fun h => (by decide : ¬Nat.Prime 4) (h ▸ hp.1)
  obtain ⟨_, hn2, hn3, hn5⟩ := hp
  omega

/-- Connect a successor-closed part of an actual completion to the small-leaf tables
and both large-leaf tail factors. Explicit exceptional labels must lie within the cutoff. -/
theorem completion_residual_le_graph_tables {a e : ℕ} {S U : Finset ℕ} {cfg : CapConfig}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hU : U ⊆ S) (hcfg : TailCutoffCorrect cfg)
    (hthree : successorCharge U 3 ≤ cfg.remainingThree)
    (hfive : ∀ b, cfg.remainingFive = some b → successorCharge U 5 ≤ b)
    (hallowed : ∀ xs, cfg.exceptions = some xs → ∀ p ∈ U, p % 3 = 2 → p ∈ xs)
    (hwithin : ∀ xs, cfg.exceptions = some xs → ∀ p ∈ xs, p ≤ cfg.cutoff)
    (hforbid : ∀ p ∈ U, p ∉ cfg.forced)
    (hclosed : ∀ p ∈ U, ∀ q ∈ simpleChildren p, q ∈ U) :
    (∏ p ∈ U, abundance p) ≤
      ((tableFreeLeaves cfg).map (pathBound cfg)).prod * knapsack cfg (tableOptions cfg) *
        (mersenneTail cfg * (if cfg.remainingFive.isNone then nonMersenneTail cfg else 1)) := by
  let L := leaves U (parentFromSuccessor U)
  let P := largeFreeLeaves cfg L
  have hNoChild : ∀ p ∈ U, ∀ q ∈ simpleChildren p, q ∉ cfg.forced :=
    fun p hp q hq => hforbid q (hclosed p hp q hq)
  have hEligible : ∀ p ∈ U, eligible cfg p = true := fun _ hp =>
    eligible_of_completion ha he hS hperfect hU hthree hfive hallowed hforbid hNoChild hp
  have hLeaf (p : ℕ) (hp : p ∈ L) : p ∈ U ∧ simpleChildren p = [] :=
    (completion_leaf_iff_no_children ha he hS hperfect hU hclosed).mp hp
  have hLU : L ⊆ U := fun p hp => (hLeaf p hp).1
  have hSmall (p : ℕ) (hp : p ∈ L) (hcut : p ≤ cfg.cutoff) :
      SmallAdmittedLeaf cfg p := ⟨hcut, hEligible p (hLU hp), (hLeaf p hp).2⟩
  have hcosts := table_leaf_cost_le hLU hthree hfive
  have hDisabled : cfg.exceptions.isSome ∧ cfg.remainingFive.isNone →
      ∀ p ∈ L, cfg.cutoff < p → costs cfg p = (0, 0) := by
    intro hd p hp hcut
    cases hex : cfg.exceptions with
    | none => simp [hex] at hd
    | some xs =>
      have h3 := high_leaf_three_zero_of_explicit_exceptions
        (hS p (hU (hLU hp))) hex hcut (hwithin xs hex) (hEligible p (hLU hp))
      apply Prod.ext
      · exact h3
      · cases hf : cfg.remainingFive with
        | none => simp [costs, hf]
        | some _ => simp [hf] at hd
  have hP (p : ℕ) (hp : p ∈ P) : p ∈ L ∧ cfg.cutoff < p ∧ costs cfg p = (0, 0) := by
    have h := mem_filter.mp hp
    have g := mem_filter.mp h.1
    exact ⟨g.1, lt_of_not_ge g.2, h.2⟩
  let profile (p : ℕ) : ℕ × ℕ := ((p + 1).factorization 2, (p + 1).factorization 5)
  have hshape (p : ℕ) (hp : p ∈ P) :
      1 ≤ (profile p).1 ∧ p + 1 = 2 ^ (profile p).1 * 5 ^ (profile p).2 := by
    obtain ⟨hpL, _, hpCost⟩ := hP p hp
    have hf := free_leaf_shape (hS p (hU (hLU hpL))) (hLeaf p hpL).2 hpCost
    exact ⟨hf.2.1, hf.1⟩
  have ht := large_free_leaf_caps_le cfg hcfg P profile
    (fun p hp => (hP p hp).2.1)
    (fun p hp => by
      have hq := hS p (hU (hLU (hP p hp).1))
      exact ⟨prime_gt_five hq, hq.1⟩)
    (fun p hp => (hP p hp).2.2) hshape
  have htail : (∏ p ∈ P, fullPathBound p) ≤
      mersenneTail cfg * (if cfg.remainingFive.isNone then nonMersenneTail cfg else 1) := by
    simpa only [basicCap, fullPathBound] using ht
  have hBounds := leaf_caps_le_tables hcfg.cutoff_pos hSmall hcosts.1 hcosts.2 hDisabled
    fullPathBound (by
      intro p hp hcut
      have hq : (1 : ℚ) < (p : ℚ) := by
        exact_mod_cast (show 1 < p by have := hcfg.cutoff_pos; omega)
      unfold fullPathBound
      positivity)
    (fun _ _ hcut _ => fullPathBound_le_outsideCap hcfg.cutoff_pos hcut) htail
  exact (completion_product_le_table_leaves ha he hS hperfect hU hcfg.cutoff_pos
    hthree hfive hallowed hforbid hNoChild).trans hBounds

/-- An actual completion with the specified saturated forced block and table budgets is
bounded by the exact program expression `graphCap cfg`. -/
theorem completion_abundance_le_graphCap {a e : ℕ} {S : Finset ℕ} {cfg : CapConfig}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hcfg : TailCutoffCorrect cfg)
    (hnodup : cfg.forced.Nodup) (hT : cfg.forced.toFinset ⊆ S)
    (hspent : ∀ q ∈ cfg.forced.toFinset, 1 ≤ committedCharge a e cfg.forced.toFinset q)
    (hthree : 2 ≤ committedCharge a e cfg.forced.toFinset 3 + cfg.remainingThree)
    (hfive : ∀ b, cfg.remainingFive = some b →
      e ≤ committedCharge a e cfg.forced.toFinset 5 + b)
    (hallowed : ∀ xs, cfg.exceptions = some xs →
      ∀ p ∈ S \ cfg.forced.toFinset, p % 3 = 2 → p ∈ xs)
    (hwithin : ∀ xs, cfg.exceptions = some xs → ∀ p ∈ xs, p ≤ cfg.cutoff) :
    requiredAbundance a e ≤ graphCap cfg := by
  let T := cfg.forced.toFinset
  let U := S \ T
  have hU : U ⊆ S := Finset.sdiff_subset
  have hDis : Disjoint T U :=
    Finset.disjoint_left.mpr fun _ ht hu => (mem_sdiff.mp hu).2 ht
  have hU3 : successorCharge U 3 ≤ cfg.remainingThree := by
    have h := completion_residual_three_le ha he hS hperfect hT hU hDis
    change committedCharge a e T 3 + successorCharge U 3 ≤ 2 at h
    change 2 ≤ committedCharge a e T 3 + cfg.remainingThree at hthree
    omega
  have hU5 : ∀ b, cfg.remainingFive = some b → successorCharge U 5 ≤ b := by
    intro b hb
    have h := completion_residual_five_le ha he hS hperfect hT hU hDis
    change committedCharge a e T 5 + successorCharge U 5 ≤ e at h
    have hc : e ≤ committedCharge a e T 5 + b := hfive b hb
    omega
  have hForbidden (p : ℕ) (hp : p ∈ U) : p ∉ cfg.forced :=
    fun h => (mem_sdiff.mp hp).2 (List.mem_toFinset.mpr h)
  have hClosed := completion_saturated_complement_closed ha he hS hperfect hT hspent
  have huBound := completion_residual_le_graph_tables ha he hS hperfect hU hcfg
    hU3 hU5 hallowed hwithin hForbidden hClosed
  have hfactor : (∏ p ∈ S, abundance p) = (cfg.forced.map abundance).prod *
      ∏ p ∈ U, abundance p := by
    rw [← List.prod_toFinset abundance hnodup, mul_comm]
    exact (Finset.prod_sdiff hT).symm
  have hforced0 : 0 ≤ (cfg.forced.map abundance).prod := by
    rw [← List.prod_toFinset abundance hnodup]
    apply Finset.prod_nonneg
    intro p _
    unfold abundance
    positivity
  rw [← completion_required_abundance ha he hS hperfect, hfactor]
  simpa only [graphCap, mul_assoc] using mul_le_mul_of_nonneg_left huBound hforced0

#print axioms completion_residual_le_graph_tables
#print axioms completion_abundance_le_graphCap

end Erdos1052FixedCore
