import «erdos-1052-child-paths»
import Mathlib.Tactic.Ring

/-!
# Removing exceptional upward paths from an ordered parent graph
-/

namespace Erdos1052ExceptionPaths

open Finset Erdos1052ChildPaths
open scoped BigOperators

variable {S : Finset ℕ} {parent : ℕ → Option ℕ}

/-- The unique maximal path from a vertex in the finite graph. -/
noncomputable def upwardPath (h : OrderedParent S parent) (p : ℕ) : List ℕ :=
  if hp : p ∈ S then Classical.choose (h.exists_path hp) else []

theorem upwardPath_spec (h : OrderedParent S parent) {p : ℕ} (hp : p ∈ S) :
    UpPath parent p (upwardPath h p) := by
  simpa only [upwardPath, dif_pos hp] using Classical.choose_spec (h.exists_path hp)

noncomputable def upwardVertices (h : OrderedParent S parent) (p : ℕ) : Finset ℕ :=
  (upwardPath h p).toFinset

theorem mem_upwardVertices_self (h : OrderedParent S parent) {p : ℕ} (hp : p ∈ S) :
    p ∈ upwardVertices h p :=
  List.mem_toFinset.mpr (upwardPath_spec h hp).first_mem

theorem upwardVertices_step (h : OrderedParent S parent) {p r : ℕ}
    (hp : p ∈ S) (he : parent p = some r) :
    upwardVertices h p = insert p (upwardVertices h r) := by
  have hr := (h.edge hp he).1
  have hpath := (upwardPath_spec h hp).unique (UpPath.step he (upwardPath_spec h hr))
  simp only [upwardVertices, hpath, List.toFinset_cons]

private theorem path_contains_parent {p : ℕ} {path : List ℕ}
    (hp : UpPath parent p path) {q r : ℕ} (hq : q ∈ path) (he : parent q = some r) :
    r ∈ path := by
  induction hp with
  | last p hn =>
    have hqp : q = p := by simpa using hq
    subst q
    simp [hn] at he
  | @step p s rest hs hrest ih =>
    rcases List.mem_cons.mp hq with rfl | hq
    · have hsr : s = r := Option.some.inj (hs.symm.trans he)
      subst r
      exact List.mem_cons_of_mem _ hrest.first_mem
    · exact List.mem_cons_of_mem p (ih hq)

/-- Remove each exceptional vertex and every parent above it. -/
noncomputable def removed (h : OrderedParent S parent) (E : Finset ℕ) : Finset ℕ :=
  E.biUnion (upwardVertices h)

noncomputable def residual (h : OrderedParent S parent) (E : Finset ℕ) : Finset ℕ :=
  S \ removed h E

theorem exceptions_subset_removed (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) : E ⊆ removed h E := by
  intro q hq
  exact mem_biUnion.mpr ⟨q, hq, mem_upwardVertices_self h (hE hq)⟩

theorem residual_avoids_exceptions (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) {q : ℕ} (hq : q ∈ residual h E) : q ∉ E :=
  fun he => (mem_sdiff.mp hq).2 (exceptions_subset_removed h hE he)

theorem removed_subset (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) : removed h E ⊆ S := by
  intro q hq
  obtain ⟨p, hp, hmem⟩ := mem_biUnion.mp hq
  exact ((upwardPath_spec h (hE hp)).mem_set_and_ge h (hE hp)
    (List.mem_toFinset.mp hmem)).1

theorem removed_contains_parent (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) {q r : ℕ} (hq : q ∈ removed h E) (he : parent q = some r) :
    r ∈ removed h E := by
  obtain ⟨p, hp, hqpath⟩ := mem_biUnion.mp hq
  exact mem_biUnion.mpr ⟨p, hp, List.mem_toFinset.mpr
    (path_contains_parent (upwardPath_spec h (hE hp)) (List.mem_toFinset.mp hqpath) he)⟩

/-- If a parent survives removal, all its original children survive as well. -/
theorem residual_keeps_children (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) {q r : ℕ} (hq : q ∈ S) (he : parent q = some r)
    (hr : r ∈ residual h E) : q ∈ residual h E := by
  exact mem_sdiff.mpr ⟨hq, fun hremoved =>
    (mem_sdiff.mp hr).2 (removed_contains_parent h hE hremoved he)⟩

/-- Restrict the original parent function by discarding edges whose parent was removed. -/
def restrictParent (R : Finset ℕ) (parent : ℕ → Option ℕ) (q : ℕ) : Option ℕ :=
  match parent q with
  | none => none
  | some r => if r ∈ R then some r else none

theorem restrictParent_eq_some_iff {R : Finset ℕ} {q r : ℕ} :
    restrictParent R parent q = some r ↔ parent q = some r ∧ r ∈ R := by
  cases he : parent q with
  | none => simp [restrictParent, he]
  | some p =>
    by_cases hp : p ∈ R <;> simp [restrictParent, he, hp, Option.some.injEq]
    · exact fun h => h ▸ hp
    · exact fun heq hr => hp (heq.symm ▸ hr)

theorem residual_ordered (h : OrderedParent S parent) (E : Finset ℕ) :
    OrderedParent (residual h E) (restrictParent (residual h E) parent) := by
  refine ⟨fun p hp => h.labels p (mem_sdiff.mp hp).1, ?_⟩
  intro q r hq he
  obtain ⟨he, hr⟩ := restrictParent_eq_some_iff.mp he
  exact ⟨hr, (h.edge (mem_sdiff.mp hq).1 he).2⟩

/-- Removing the exceptional paths never creates new leaves in the residual graph. -/
theorem residual_leaves (h : OrderedParent S parent) {E : Finset ℕ} (hE : E ⊆ S) :
    leaves (residual h E) (restrictParent (residual h E) parent) =
      leaves S parent \ removed h E := by
  ext p
  simp only [mem_leaves, mem_sdiff]
  constructor
  · rintro ⟨hp, hl⟩
    refine ⟨⟨(mem_sdiff.mp hp).1, ?_⟩, (mem_sdiff.mp hp).2⟩
    intro q hq he
    exact hl q (residual_keeps_children h hE hq he hp)
      (restrictParent_eq_some_iff.mpr ⟨he, hp⟩)
  · rintro ⟨⟨hp, hl⟩, hn⟩
    refine ⟨mem_sdiff.mpr ⟨hp, hn⟩, ?_⟩
    intro q hq he
    exact hl q (mem_sdiff.mp hq).1 (restrictParent_eq_some_iff.mp he).1

section Abundancy

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem prod_biUnion_le (E : Finset ℕ) (vertices : ℕ → Finset ℕ) :
    (∏ q ∈ E.biUnion vertices, simpleFactor q : K) ≤
      ∏ p ∈ E, ∏ q ∈ vertices p, simpleFactor q := by
  induction E using Finset.induction_on with
  | empty => simp
  | @insert p E hp ih =>
    rw [Finset.biUnion_insert, Finset.prod_insert hp]
    have hnonneg : ∀ U : Finset ℕ, 0 ≤ (∏ q ∈ U, simpleFactor q : K) :=
      fun _ => Finset.prod_nonneg fun q _ => zero_le_one.trans (one_le_simpleFactor q)
    have hinter : 1 ≤ (∏ q ∈ vertices p ∩ E.biUnion vertices, simpleFactor q : K) :=
      Finset.one_le_prod fun q _ => one_le_simpleFactor q
    calc
      _ ≤ (∏ q ∈ vertices p ∪ E.biUnion vertices, simpleFactor q) *
          (∏ q ∈ vertices p ∩ E.biUnion vertices, simpleFactor q) :=
        le_mul_of_one_le_right (hnonneg _) hinter
      _ = (∏ q ∈ vertices p, simpleFactor q) *
          (∏ q ∈ E.biUnion vertices, simpleFactor q) := Finset.prod_union_inter
      _ ≤ _ := mul_le_mul_of_nonneg_left ih (hnonneg _)

/-- Shared portions of paths may be counted more than once for the upper bound. -/
theorem removed_prod_le_paths (h : OrderedParent S parent) (E : Finset ℕ) :
    (∏ q ∈ removed h E, simpleFactor q : K) ≤
      ∏ p ∈ E, ∏ q ∈ upwardVertices h p, simpleFactor q :=
  prod_biUnion_le E (upwardVertices h)

theorem removed_prod_le_caps (h : OrderedParent S parent) {E : Finset ℕ} (hE : E ⊆ S)
    (cap : ℕ → K)
    (hcap : ∀ p ∈ E, ∀ {path}, UpPath parent p path →
      (∏ q ∈ path.toFinset, simpleFactor q) ≤ cap p) :
    (∏ q ∈ removed h E, simpleFactor q : K) ≤ ∏ p ∈ E, cap p := by
  refine (removed_prod_le_paths h E).trans (Finset.prod_le_prod ?_ ?_)
  · intro p hp
    exact Finset.prod_nonneg fun q _ => zero_le_one.trans (one_le_simpleFactor q)
  · intro p hp
    exact hcap p hp (upwardPath_spec h (hE hp))

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The two pieces multiply to the original simple-prime product. -/
theorem prod_eq_removed_mul_residual (h : OrderedParent S parent) {E : Finset ℕ} (hE : E ⊆ S) :
    (∏ q ∈ S, simpleFactor q : K) =
      (∏ q ∈ removed h E, simpleFactor q) * (∏ q ∈ residual h E, simpleFactor q) := by
  rw [mul_comm]
  exact (Finset.prod_sdiff (removed_subset h hE)).symm

/-- If the first parent is itself exceptional, that parent's path covers the entire tail. -/
noncomputable def chargedVertices (h : OrderedParent S parent) (E : Finset ℕ) (p : ℕ) :
    Finset ℕ := by
  classical
  exact if ∃ r ∈ E, parent p = some r then {p} else upwardVertices h p

theorem charged_union_eq_removed (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) : E.biUnion (chargedVertices h E) = removed h E := by
  classical
  apply Subset.antisymm
  · intro q hq
    obtain ⟨p, hp, hq⟩ := mem_biUnion.mp hq
    refine mem_biUnion.mpr ⟨p, hp, ?_⟩
    by_cases he : ∃ r ∈ E, parent p = some r
    · have hqp : q = p := by simpa [chargedVertices, he] using hq
      subst q
      exact mem_upwardVertices_self h (hE hp)
    · simpa [chargedVertices, he] using hq
  · have hcover : ∀ k p, S.sup id - p = k → p ∈ E →
        upwardVertices h p ⊆ E.biUnion (chargedVertices h E) := by
      intro k
      induction k using Nat.strong_induction_on with
      | h k ih =>
        intro p hk hp q hq
        by_cases he : ∃ r ∈ E, parent p = some r
        · obtain ⟨r, hr, hpr⟩ := he
          have he : ∃ r ∈ E, parent p = some r := ⟨r, hr, hpr⟩
          rw [upwardVertices_step h (hE hp) hpr] at hq
          rcases mem_insert.mp hq with hqp | hq
          · subst q
            exact mem_biUnion.mpr ⟨p, hp, by simp [chargedVertices, he]⟩
          · have hlt := h.parent_lt (hE hp) hpr
            have hsup : r ≤ S.sup id := Finset.le_sup (f := id) (hE hr)
            have hsmaller : S.sup id - r < k := by omega
            exact ih (S.sup id - r) hsmaller r rfl hr hq
        · exact mem_biUnion.mpr ⟨p, hp, by simpa [chargedVertices, he] using hq⟩
    intro q hq
    obtain ⟨p, hp, hq⟩ := mem_biUnion.mp hq
    exact hcover (S.sup id - p) p rfl hp hq

/-- The cap for a vertex with a faster first step. -/
def exceptionalCap (p : ℕ) : K := (2 * ((p : K) + 1)) / (2 * (p : K) - 1)

private theorem simpleFactor_eq_fraction {p : ℕ} (hp : 2 ≤ p) :
    (simpleFactor p : K) = ((p : K) + 1) / (p : K) := by
  have hp0 : (p : K) ≠ 0 := by exact_mod_cast (show p ≠ 0 by omega)
  unfold simpleFactor
  field_simp

theorem simpleFactor_le_exceptionalCap {p : ℕ} (hp : 2 ≤ p) :
    (simpleFactor p : K) ≤ exceptionalCap p := by
  have hp' : (2 : K) ≤ p := by exact_mod_cast hp
  rw [simpleFactor_eq_fraction hp, exceptionalCap]
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem simpleFactor_mul_basicCap_le_exceptionalCap {p r : ℕ}
    (hp : 2 ≤ p) (hr : 4 * p - 1 ≤ r) :
    (simpleFactor p : K) * basicCap r ≤ exceptionalCap p := by
  have hp' : (2 : K) ≤ p := by exact_mod_cast hp
  have hcast : ((4 * p - 1 : ℕ) : K) = 4 * (p : K) - 1 := by
    rw [Nat.cast_sub (by omega), Nat.cast_mul]
    norm_num
  have hp0 : (p : K) ≠ 0 := by linarith
  have htwo : 2 * (p : K) - 1 ≠ 0 := by linarith
  have hfour : 4 * (p : K) - 1 - 1 ≠ 0 := by linarith
  calc
    _ ≤ simpleFactor p * basicCap (4 * p - 1) :=
      mul_le_mul_of_nonneg_left (basicCap_antitone (by omega) hr)
        (zero_le_one.trans (one_le_simpleFactor p))
    _ = _ := by
      rw [simpleFactor_eq_fraction hp, basicCap, exceptionalCap, hcast, div_mul_div_comm]
      exact (div_eq_div_iff (mul_ne_zero hp0 hfour) htwo).2 (by ring)

theorem path_prod_le_exceptionalCap (h : OrderedParent S parent) {p : ℕ} (hp : p ∈ S)
    (hg : ∀ r, parent p = some r → 4 * p - 1 ≤ r) {path : List ℕ}
    (hpath : UpPath parent p path) :
    (∏ q ∈ path.toFinset, simpleFactor q : K) ≤ exceptionalCap p := by
  cases hpath with
  | last p _ => simpa using simpleFactor_le_exceptionalCap (K := K) (h.labels p hp)
  | @step p r rest hpr hrest =>
    have hnodup := (UpPath.step hpr hrest).nodup h hp
    have hnot : p ∉ rest.toFinset :=
      fun hm => (List.nodup_cons.mp hnodup).1 (List.mem_toFinset.mp hm)
    rw [List.toFinset_cons, Finset.prod_insert hnot]
    have htail := hrest.prod_le_basicCap (K := K) h (h.edge hp hpr).1
    exact (mul_le_mul_of_nonneg_left htail (zero_le_one.trans (one_le_simpleFactor p))).trans
      (simpleFactor_mul_basicCap_le_exceptionalCap (h.labels p hp) (hg r hpr))

/-- Each exceptional path is charged at its faster-step cap, including when it enters another
exceptional path immediately. The argument permits any number of exceptional vertices. -/
theorem removed_prod_le_exceptionalCaps (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S)
    (hg : ∀ p ∈ E, ∀ r ∉ E, parent p = some r → 4 * p - 1 ≤ r) :
    (∏ q ∈ removed h E, simpleFactor q : K) ≤ ∏ p ∈ E, exceptionalCap p := by
  classical
  rw [← charged_union_eq_removed h hE]
  refine (prod_biUnion_le E (chargedVertices h E)).trans (Finset.prod_le_prod ?_ ?_)
  · intro p hp
    exact Finset.prod_nonneg fun q _ => zero_le_one.trans (one_le_simpleFactor q)
  · intro p hp
    by_cases he : ∃ r ∈ E, parent p = some r
    · simpa [chargedVertices, he] using
        simpleFactor_le_exceptionalCap (K := K) (h.labels p (hE hp))
    · simpa [chargedVertices, he, upwardVertices] using
        path_prod_le_exceptionalCap (K := K) h (hE hp)
          (fun r hpr => hg p hp r (fun hr => he ⟨r, hr, hpr⟩) hpr)
          (upwardPath_spec h (hE hp))

theorem prod_le_exceptionalCaps_mul_residual (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S)
    (hg : ∀ p ∈ E, ∀ r ∉ E, parent p = some r → 4 * p - 1 ≤ r) :
    (∏ q ∈ S, simpleFactor q : K) ≤
      (∏ p ∈ E, exceptionalCap p) * (∏ q ∈ residual h E, simpleFactor q) := by
  rw [prod_eq_removed_mul_residual h hE]
  exact mul_le_mul_of_nonneg_right (removed_prod_le_exceptionalCaps h hE hg)
    (Finset.prod_nonneg fun q _ => zero_le_one.trans (one_le_simpleFactor q))

theorem exceptionalCap_antitone {p r : ℕ} (hp : 2 ≤ p) (hpr : p ≤ r) :
    (exceptionalCap r : K) ≤ exceptionalCap p := by
  have hp' : (2 : K) ≤ p := by exact_mod_cast hp
  have hpr' : (p : K) ≤ r := by exact_mod_cast hpr
  unfold exceptionalCap
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem removed_prod_le_uniformCap (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) (hg : ∀ p ∈ E, ∀ r ∉ E, parent p = some r → 4 * p - 1 ≤ r)
    {p₀ : ℕ} (hp₀ : 2 ≤ p₀) (hmin : ∀ p ∈ E, p₀ ≤ p) :
    (∏ q ∈ removed h E, simpleFactor q : K) ≤ exceptionalCap p₀ ^ E.card := by
  calc
    _ ≤ (∏ p ∈ E, exceptionalCap p : K) := removed_prod_le_exceptionalCaps h hE hg
    _ ≤ ∏ _ ∈ E, exceptionalCap p₀ := Finset.prod_le_prod
      (fun p hp => zero_le_one.trans ((one_le_simpleFactor p).trans
        (simpleFactor_le_exceptionalCap (h.labels p (hE hp)))))
      (fun p hp => exceptionalCap_antitone hp₀ (hmin p hp))
    _ = _ := Finset.prod_const _

/-- Two exceptional primes at least eleven contribute at most two factors of eight sevenths. -/
theorem removed_prod_le_at_most_two (h : OrderedParent S parent) {E : Finset ℕ}
    (hE : E ⊆ S) (hcard : E.card ≤ 2)
    (hg : ∀ p ∈ E, ∀ r ∉ E, parent p = some r → 4 * p - 1 ≤ r)
    (hmin : ∀ p ∈ E, 11 ≤ p) :
    (∏ q ∈ removed h E, simpleFactor q : K) ≤ 64 / 49 := by
  have hcap : (exceptionalCap 11 : K) = 8 / 7 := by norm_num [exceptionalCap]
  have hprod := removed_prod_le_uniformCap (K := K) h hE hg (by decide : 2 ≤ 11) hmin
  rw [hcap] at hprod
  calc
    _ ≤ (8 / 7 : K) ^ E.card := hprod
    _ ≤ (8 / 7 : K) ^ 2 := pow_le_pow_right₀ (by norm_num) hcard
    _ = _ := by norm_num

end Abundancy

#print axioms residual_keeps_children
#print axioms residual_leaves
#print axioms removed_prod_le_caps
#print axioms prod_eq_removed_mul_residual
#print axioms charged_union_eq_removed
#print axioms removed_prod_le_exceptionalCaps
#print axioms prod_le_exceptionalCaps_mul_residual
#print axioms removed_prod_le_at_most_two

end Erdos1052ExceptionPaths
