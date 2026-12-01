import «erdos-1052-child-paths»
import «erdos-1052-finite-certificate»

/-!
# From an ordered parent graph to the fixed-core leaf caps
-/

namespace Erdos1052FixedCore

open Finset Erdos1052ChildPaths
open scoped BigOperators

private theorem path_admitted {cfg : CapConfig} {S : Finset ℕ} {parent : ℕ → Option ℕ}
    {p : ℕ}
    (hg : OrderedParent S parent) (hp : p ∈ S) (path : List ℕ) (hpath : UpPath parent p path)
    (hdiv : ∀ p ∈ S, ∀ r, parent p = some r → p ∣ r + 1)
    (hsmall : ∀ p ∈ S, p ≤ cfg.cutoff → eligible cfg p = true) :
    ∃ rest, path = p :: rest ∧ AdmittedPath cfg p rest := by
  induction hpath with
  | last p _ => exact ⟨[], rfl, hg.labels p hp⟩
  | @step p r path hpr hpath ih =>
    obtain ⟨hr, hgrow⟩ := hg.edge hp hpr
    obtain ⟨rest, rfl, hrest⟩ := ih hr
    have hp2 : 2 * p ≤ r + 1 := by omega
    exact ⟨r :: rest, rfl, hg.labels p hp, hp2, hdiv p hp r hpr, hsmall r hr, hrest⟩

/-- Small leaves use their finite table caps, and exterior leaves retain their individual
telescoping caps for summing the tails. -/
theorem product_le_depth_three_leaf_caps_of_exterior {cfg : CapConfig} {S : Finset ℕ}
    {parent : ℕ → Option ℕ}
    (capLarge : ℕ → ℚ)
    (hc : 0 < cfg.cutoff) (hg : OrderedParent S parent)
    (hdiv : ∀ p ∈ S, ∀ r, parent p = some r → p ∣ r + 1)
    (hsmall : ∀ p ∈ S, p ≤ cfg.cutoff → eligible cfg p = true)
    (hlarge : ∀ p ∈ S, cfg.cutoff < p → fullPathBound p ≤ capLarge p) :
    (∏ p ∈ S, abundance p) ≤ ∏ p ∈ leaves S parent,
      if p ≤ cfg.cutoff then pathBound cfg p else capLarge p := by
  let cap p := if p ≤ cfg.cutoff then pathBound cfg p else capLarge p
  have hp := hg.prod_le_leafCaps_list (K := ℚ) cap (by
    intro p hp path hpath
    obtain ⟨rest, rfl, hrest⟩ :=
      path_admitted hg (mem_leaves.mp hp).1 path hpath hdiv hsmall
    change abundance p * (rest.map abundance).prod ≤ cap p
    by_cases hp' : p ≤ cfg.cutoff
    · simpa only [cap, if_pos hp'] using pathBound_sound hc hrest
    · simpa only [cap, if_neg hp'] using (fullPathBound_sound hrest).trans
        (hlarge p (mem_leaves.mp hp).1 (lt_of_not_ge hp')))
  exact hp

/-- Every eligible ordered graph is bounded by its small-leaf caps and the common outside cap. -/
theorem product_le_depth_three_leaf_caps {cfg : CapConfig} {S : Finset ℕ}
    {parent : ℕ → Option ℕ}
    (hc : 0 < cfg.cutoff) (hg : OrderedParent S parent)
    (hdiv : ∀ p ∈ S, ∀ r, parent p = some r → p ∣ r + 1)
    (hsmall : ∀ p ∈ S, p ≤ cfg.cutoff → eligible cfg p = true) :
    (∏ p ∈ S, abundance p) ≤ ∏ p ∈ leaves S parent,
      if p ≤ cfg.cutoff then pathBound cfg p else outsideCap cfg :=
  product_le_depth_three_leaf_caps_of_exterior (fun _ => outsideCap cfg) hc hg hdiv hsmall
    (fun _ _ => fullPathBound_le_outsideCap hc)

#print axioms product_le_depth_three_leaf_caps_of_exterior
#print axioms product_le_depth_three_leaf_caps

end Erdos1052FixedCore
