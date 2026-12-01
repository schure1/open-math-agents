import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Finset.Union
import Mathlib.Data.List.Chain
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push

namespace Erdos1052ChildPaths

open Finset
open scoped BigOperators

/-- The parent is unique by construction and every parent edge stays in the finite set. -/
structure OrderedParent (S : Finset ℕ) (parent : ℕ → Option ℕ) : Prop where
  labels : ∀ p ∈ S, 2 ≤ p
  edge : ∀ {p r}, p ∈ S → parent p = some r → r ∈ S ∧ 2 * p - 1 ≤ r

/-- Select the parent from divisibility of successors. Uniqueness is proved separately. -/
noncomputable def parentFromSuccessor (S : Finset ℕ) (p : ℕ) : Option ℕ := by
  classical
  exact if hex : ∃ r ∈ S, p ∣ r + 1 then some hex.choose else none

theorem parentFromSuccessor_eq_some_iff {S : Finset ℕ} {p r : ℕ}
    (hunique : ∀ q ∈ S, ∀ t ∈ S, p ∣ q + 1 → p ∣ t + 1 → q = t) :
    parentFromSuccessor S p = some r ↔ r ∈ S ∧ p ∣ r + 1 := by
  classical
  unfold parentFromSuccessor
  split
  next hex =>
    rw [Option.some.injEq]
    constructor
    · rintro rfl
      exact hex.choose_spec
    · rintro ⟨hr, hdvd⟩
      exact hunique _ hex.choose_spec.1 r hr hex.choose_spec.2 hdvd
  next hn =>
    constructor
    · simp
    · intro hr
      exact (hn ⟨r, hr⟩).elim

/-- Odd labels above one turn uniqueness of divisibility parents into an ordered graph. -/
theorem orderedParent_of_successor {S : Finset ℕ}
    (hlabels : ∀ p ∈ S, 2 ≤ p) (hodd : ∀ p ∈ S, Odd p)
    (hunique : ∀ p ∈ S, ∀ q ∈ S, ∀ r ∈ S, p ∣ q + 1 → p ∣ r + 1 → q = r) :
    OrderedParent S (parentFromSuccessor S) := by
  refine ⟨hlabels, ?_⟩
  intro p r hp he
  obtain ⟨hr, k, hk⟩ := (parentFromSuccessor_eq_some_iff (hunique p hp)).mp he
  refine ⟨hr, ?_⟩
  have hk2 : 2 ≤ k := by
    by_contra hsmall
    have hk01 : k = 0 ∨ k = 1 := by omega
    rcases hk01 with rfl | rfl
    · simp at hk
    · simp only [mul_one] at hk
      obtain ⟨i, hi⟩ := hodd p hp
      obtain ⟨j, hj⟩ := hodd r hr
      omega
  have hmul : p * 2 ≤ p * k := Nat.mul_le_mul_left p hk2
  omega

/-- A path following the parent function all the way to a vertex without a parent. -/
inductive UpPath (parent : ℕ → Option ℕ) : ℕ → List ℕ → Prop
  | last (p : ℕ) : parent p = none → UpPath parent p [p]
  | step {p r : ℕ} {rest : List ℕ} :
      parent p = some r → UpPath parent r rest → UpPath parent p (p :: rest)

/-- The vertices without a child inside the selected set. -/
noncomputable def leaves (S : Finset ℕ) (parent : ℕ → Option ℕ) : Finset ℕ := by
  classical
  exact S.filter fun p => ∀ q ∈ S, parent q ≠ some p

@[simp] theorem mem_leaves {S : Finset ℕ} {parent : ℕ → Option ℕ} {p : ℕ} :
    p ∈ leaves S parent ↔ p ∈ S ∧ ∀ q ∈ S, parent q ≠ some p := by
  classical
  simp [leaves]

theorem mem_leaves_successor_iff {S : Finset ℕ} {p : ℕ}
    (hunique : ∀ q ∈ S, ∀ r ∈ S, ∀ t ∈ S, q ∣ r + 1 → q ∣ t + 1 → r = t) :
    p ∈ leaves S (parentFromSuccessor S) ↔ p ∈ S ∧ ∀ q ∈ S, ¬ q ∣ p + 1 := by
  rw [mem_leaves]
  constructor
  · rintro ⟨hp, hleaf⟩
    refine ⟨hp, fun q hq hdiv => ?_⟩
    exact hleaf q hq ((parentFromSuccessor_eq_some_iff (hunique q hq)).mpr ⟨hp, hdiv⟩)
  · rintro ⟨hp, hleaf⟩
    refine ⟨hp, fun q hq he => ?_⟩
    exact hleaf q hq ((parentFromSuccessor_eq_some_iff (hunique q hq)).mp he).2

theorem UpPath.first_mem {parent : ℕ → Option ℕ} {p : ℕ} {path : List ℕ}
    (h : UpPath parent p path) : p ∈ path := by
  cases h <;> simp

theorem UpPath.head_eq {parent : ℕ → Option ℕ} {p : ℕ} {path : List ℕ}
    (h : UpPath parent p path) : path.head? = some p := by
  cases h <;> rfl

theorem UpPath.exists_cons {parent : ℕ → Option ℕ} {p : ℕ} {path : List ℕ}
    (h : UpPath parent p path) : ∃ rest, path = p :: rest := by
  cases h <;> exact ⟨_, rfl⟩

theorem UpPath.unique {parent : ℕ → Option ℕ} {p : ℕ} {path : List ℕ}
    (h : UpPath parent p path) : ∀ {other}, UpPath parent p other → path = other := by
  induction h with
  | last p he =>
    intro other ho
    cases ho with
    | last => rfl
    | step ho _ => simp [he] at ho
  | @step p r rest he ht ih =>
    intro other ho
    cases ho with
    | last _ hn => simp [hn] at he
    | @step _ r' rest' he' ht' =>
      have hr : r = r' := Option.some.inj (he.symm.trans he')
      subst r'
      rw [ih ht']

theorem OrderedParent.parent_lt {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {p r : ℕ} (hp : p ∈ S) (he : parent p = some r) :
    p < r := by
  have hp2 := h.labels p hp
  have hr := (h.edge hp he).2
  omega

theorem UpPath.mem_set_and_ge {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {p : ℕ} {path : List ℕ} (hp : p ∈ S)
    (hpath : UpPath parent p path) {q : ℕ} (hq : q ∈ path) : q ∈ S ∧ p ≤ q := by
  induction hpath with
  | last p he =>
    have heq : q = p := by simpa using hq
    subst q
    exact ⟨hp, le_rfl⟩
  | @step p r rest he hrpath ih =>
    rcases List.mem_cons.mp hq with (rfl | hq)
    · exact ⟨hp, le_rfl⟩
    · obtain ⟨hqs, hqr⟩ := ih (h.edge hp he).1 hq
      exact ⟨hqs, (h.parent_lt hp he).le.trans hqr⟩

theorem UpPath.nodup {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {p : ℕ} {path : List ℕ} (hp : p ∈ S)
    (hpath : UpPath parent p path) : path.Nodup := by
  induction hpath with
  | last => simp
  | @step p r rest he hrest ih =>
    have hr := (h.edge hp he).1
    refine List.nodup_cons.mpr ⟨?_, ih hr⟩
    intro hmem
    exact (not_le_of_gt (h.parent_lt hp he)) (hrest.mem_set_and_ge h hr hmem).2

/-- Transfer any relation verified on parent edges to the explicit list of vertices. -/
theorem UpPath.chain_of {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {R : ℕ → ℕ → Prop}
    (hrel : ∀ {q r}, q ∈ S → parent q = some r → R q r)
    {p : ℕ} {path : List ℕ} (hp : p ∈ S) (hpath : UpPath parent p path) :
    path.IsChain R := by
  induction hpath with
  | last => simp
  | @step p r rest he hrest ih =>
    refine (ih (h.edge hp he).1).cons ?_
    intro q hq
    rw [hrest.head_eq] at hq
    have hqr : r = q := by simpa using hq
    subst q
    exact hrel hp he

/-- Iterating parents terminates because the labels increase in a finite set. -/
theorem OrderedParent.exists_path {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {p : ℕ} (hp : p ∈ S) :
    ∃ path, UpPath parent p path := by
  have aux : ∀ k p, S.sup id - p = k → p ∈ S → ∃ path, UpPath parent p path := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro p hk hp
      cases he : parent p with
      | none => exact ⟨[p], UpPath.last p he⟩
      | some r =>
        have hr := (h.edge hp he).1
        have hlt := h.parent_lt hp he
        have hsup : r ≤ S.sup id := Finset.le_sup (f := id) hr
        obtain ⟨path, hpath⟩ := ih (S.sup id - r) (by omega) r rfl hr
        exact ⟨p :: path, UpPath.step he hpath⟩
  exact aux (S.sup id - p) p rfl hp

/-- Every upward path is contained in the upward path of a leaf. -/
theorem OrderedParent.extend_from_leaf {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {p : ℕ} (hp : p ∈ S) {path : List ℕ}
    (hpath : UpPath parent p path) :
    ∃ leaf ∈ leaves S parent, ∃ full, UpPath parent leaf full ∧ path ⊆ full := by
  classical
  revert path
  induction p using Nat.strong_induction_on with
  | h p ih =>
    intro path hpath
    by_cases hl : p ∈ leaves S parent
    · exact ⟨p, hl, path, hpath, fun _ hx => hx⟩
    · have hn : ¬ ∀ q ∈ S, parent q ≠ some p :=
        fun hh => hl (mem_leaves.mpr ⟨hp, hh⟩)
      push Not at hn
      obtain ⟨q, hq, he⟩ := hn
      obtain ⟨leaf, hleaf, full, hfull, hsub⟩ :=
        ih q (h.parent_lt hq he) hq (UpPath.step he hpath)
      exact ⟨leaf, hleaf, full, hfull, fun _ hx => hsub (List.mem_cons_of_mem _ hx)⟩

/-- Every vertex of the finite graph lies on the maximal path of a leaf. -/
theorem OrderedParent.exists_leaf_path {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {p : ℕ} (hp : p ∈ S) :
    ∃ leaf ∈ leaves S parent, ∃ path, UpPath parent leaf path ∧ p ∈ path := by
  obtain ⟨path, hpath⟩ := h.exists_path hp
  obtain ⟨leaf, hleaf, full, hfull, hsub⟩ := h.extend_from_leaf hp hpath
  exact ⟨leaf, hleaf, full, hfull, hsub hpath.first_mem⟩

section Abundancy

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The factor contributed by one simple prime. -/
def simpleFactor (p : ℕ) : K := 1 + 1 / (p : K)

/-- The geometric cap for a whole path starting at this vertex. -/
def basicCap (p : ℕ) : K := ((p : K) + 1) / ((p : K) - 1)

theorem one_le_simpleFactor (p : ℕ) : 1 ≤ (simpleFactor p : K) := by
  unfold simpleFactor
  have h : 0 ≤ (1 : K) / p := by positivity
  linarith

private theorem factor_eq_div {p : ℕ} (hp : 0 < p) :
    (simpleFactor p : K) = ((p : K) + 1) / (p : K) := by
  have h : (p : K) ≠ 0 := by exact_mod_cast hp.ne'
  unfold simpleFactor
  field_simp

theorem simpleFactor_le_basicCap {p : ℕ} (hp : 2 ≤ p) :
    (simpleFactor p : K) ≤ basicCap p := by
  have hp' : (2 : K) ≤ (p : K) := by exact_mod_cast hp
  rw [factor_eq_div (by omega), basicCap]
  exact div_le_div_of_nonneg_left (by linarith) (by linarith) (by linarith)

/-- The telescope cancels the cap at the next vertex under the parent growth bound. -/
theorem simpleFactor_mul_basicCap_le {p r : ℕ} (hp : 2 ≤ p) (hr : 2 * p - 1 ≤ r) :
    (simpleFactor p : K) * basicCap r ≤ basicCap p := by
  have hp' : (2 : K) ≤ p := by exact_mod_cast hp
  have hr' : (2 : K) * p - 1 ≤ r := by
    have hn : 1 ≤ 2 * p := by omega
    exact_mod_cast hr
  have hp0 : 0 < (p : K) := by linarith
  have hp1 : 0 < (p : K) - 1 := by linarith
  have hr1 : 0 < (r : K) - 1 := by linarith
  rw [factor_eq_div (by omega), basicCap, basicCap, div_mul_div_comm]
  apply (div_le_div_iff₀ (mul_pos hp0 hr1) hp1).2
  have hmain : 0 ≤ (p : K) * ((r : K) - 1) - ((r : K) + 1) * ((p : K) - 1) := by
    nlinarith
  nlinarith [mul_nonneg (show 0 ≤ (p : K) + 1 by linarith) hmain]

/-- Any edge-recursive cap controls the product on a maximal path. -/
theorem UpPath.prod_le_of_cap {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) (cap : ℕ → K)
    (hbase : ∀ p ∈ S, parent p = none → simpleFactor p ≤ cap p)
    (hstep : ∀ p ∈ S, ∀ r, parent p = some r → simpleFactor p * cap r ≤ cap p)
    {p : ℕ} (hp : p ∈ S) {path : List ℕ} (hpath : UpPath parent p path) :
    (∏ q ∈ path.toFinset, simpleFactor q) ≤ cap p := by
  induction hpath with
  | last p he => simpa using hbase p hp he
  | @step p r rest he hrest ih =>
    have hr := (h.edge hp he).1
    have hn : p ∉ rest.toFinset := by
      intro hp'
      have hle := (hrest.mem_set_and_ge h hr (List.mem_toFinset.mp hp')).2
      exact (not_le_of_gt (h.parent_lt hp he)) hle
    rw [List.toFinset_cons, Finset.prod_insert hn]
    exact (mul_le_mul_of_nonneg_left (ih hr) (zero_le_one.trans (one_le_simpleFactor p))).trans
      (hstep p hp r he)

theorem UpPath.prod_le_basicCap {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {p : ℕ} (hp : p ∈ S) {path : List ℕ}
    (hpath : UpPath parent p path) :
    (∏ q ∈ path.toFinset, simpleFactor q) ≤ (basicCap p : K) :=
  hpath.prod_le_of_cap h basicCap
    (fun q hq _ => simpleFactor_le_basicCap (h.labels q hq))
    (fun q hq _ he => simpleFactor_mul_basicCap_le (h.labels q hq) (h.edge hq he).2) hp

private theorem product_biUnion_le (s : Finset ℕ) (t : ℕ → Finset ℕ) :
    (∏ p ∈ s.biUnion t, simpleFactor p) ≤
      (∏ l ∈ s, ∏ p ∈ t l, simpleFactor p : K) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert l s hl ih =>
    rw [Finset.biUnion_insert, Finset.prod_insert hl]
    have hu : 0 ≤ (∏ p ∈ t l ∪ s.biUnion t, simpleFactor p : K) :=
      Finset.prod_nonneg fun p _ => zero_le_one.trans (one_le_simpleFactor p)
    have hi : 1 ≤ (∏ p ∈ t l ∩ s.biUnion t, simpleFactor p : K) :=
      Finset.one_le_prod fun p _ => one_le_simpleFactor p
    calc
      _ ≤ (∏ p ∈ t l ∪ s.biUnion t, simpleFactor p) *
          (∏ p ∈ t l ∩ s.biUnion t, simpleFactor p) := le_mul_of_one_le_right hu hi
      _ = (∏ p ∈ t l, simpleFactor p) * (∏ p ∈ s.biUnion t, simpleFactor p) :=
        Finset.prod_union_inter
      _ ≤ _ := mul_le_mul_of_nonneg_left ih
        (Finset.prod_nonneg fun p _ => zero_le_one.trans (one_le_simpleFactor p))

/-- Any bounds for the maximal leaf paths bound the abundancy of the whole set. -/
theorem OrderedParent.prod_le_leafCaps {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) (cap : ℕ → K)
    (hcap : ∀ l ∈ leaves S parent, ∀ {path}, UpPath parent l path →
      (∏ p ∈ path.toFinset, simpleFactor p) ≤ cap l) :
    (∏ p ∈ S, simpleFactor p) ≤ ∏ l ∈ leaves S parent, cap l := by
  classical
  let paths : ℕ → List ℕ := fun l =>
    if hl : l ∈ S then Classical.choose (h.exists_path hl) else []
  have hpaths : ∀ l ∈ S, UpPath parent l (paths l) := by
    intro l hl
    simpa [paths, hl] using Classical.choose_spec (h.exists_path hl)
  let pathSet := fun l => (paths l).toFinset
  have hcover : S ⊆ (leaves S parent).biUnion pathSet := by
    intro p hp
    obtain ⟨l, hl, path, hpath, hmem⟩ := h.exists_leaf_path hp
    have he := hpath.unique (hpaths l (mem_leaves.mp hl).1)
    exact Finset.mem_biUnion.mpr ⟨l, hl, List.mem_toFinset.mpr (he ▸ hmem)⟩
  calc
    _ ≤ (∏ p ∈ (leaves S parent).biUnion pathSet, simpleFactor p : K) :=
      Finset.prod_mono_set_of_one_le one_le_simpleFactor hcover
    _ ≤ (∏ l ∈ leaves S parent, ∏ p ∈ pathSet l, simpleFactor p : K) :=
      product_biUnion_le _ _
    _ ≤ _ := Finset.prod_le_prod
      (fun _ _ => Finset.prod_nonneg fun p _ => zero_le_one.trans (one_le_simpleFactor p))
      (fun l hl => hcap l hl (hpaths l (mem_leaves.mp hl).1))

/-- The same leaf product theorem when the certificate uses a list product. -/
theorem OrderedParent.prod_le_leafCaps_list {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) (cap : ℕ → K)
    (hcap : ∀ l ∈ leaves S parent, ∀ {path}, UpPath parent l path →
      (path.map simpleFactor).prod ≤ cap l) :
    (∏ p ∈ S, simpleFactor p) ≤ ∏ l ∈ leaves S parent, cap l := by
  apply h.prod_le_leafCaps cap
  intro l hl path hpath
  rw [List.prod_toFinset simpleFactor (hpath.nodup h (mem_leaves.mp hl).1)]
  exact hcap l hl hpath

/-- The whole-set product is bounded by the geometric path cap at each leaf. -/
theorem OrderedParent.prod_le_basicCaps {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) :
    (∏ p ∈ S, simpleFactor p) ≤ (∏ l ∈ leaves S parent, basicCap l : K) :=
  h.prod_le_leafCaps basicCap fun _ hl _ hp => hp.prod_le_basicCap h (mem_leaves.mp hl).1

theorem basicCap_antitone {p r : ℕ} (hp : 2 ≤ p) (hpr : p ≤ r) :
    (basicCap r : K) ≤ basicCap p := by
  have hp' : (2 : K) ≤ p := by exact_mod_cast hp
  have hpr' : (p : K) ≤ r := by exact_mod_cast hpr
  have hp1 : 0 < (p : K) - 1 := by linarith
  have hr1 : 0 < (r : K) - 1 := by linarith
  unfold basicCap
  apply (div_le_div_iff₀ hr1 hp1).2
  nlinarith

/-- A cutoff table may use the cap at the first omitted label for all omitted parents. -/
theorem UpPath.prod_le_cutoffCap {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {X : ℕ} (hX : 1 ≤ X) (smallCap : ℕ → K)
    (hout : ∀ q ∈ S, q ≤ X → simpleFactor q * basicCap (X + 1) ≤ smallCap q)
    (hin : ∀ q ∈ S, q ≤ X → ∀ r ≤ X, parent q = some r →
      simpleFactor q * smallCap r ≤ smallCap q)
    {p : ℕ} (hp : p ∈ S) {path : List ℕ} (hpath : UpPath parent p path) :
    (∏ q ∈ path.toFinset, simpleFactor q) ≤
      if p ≤ X then smallCap p else basicCap (X + 1) := by
  let cap := fun q => if q ≤ X then smallCap q else basicCap q
  have hout1 : 1 ≤ (basicCap (X + 1) : K) :=
    (one_le_simpleFactor (X + 1)).trans (simpleFactor_le_basicCap (by omega))
  have hprod := hpath.prod_le_of_cap h cap (by
    intro q hq _
    by_cases hqX : q ≤ X
    · simpa only [cap, if_pos hqX] using
        (le_mul_of_one_le_right (zero_le_one.trans (one_le_simpleFactor q)) hout1).trans
          (hout q hq hqX)
    · simpa only [cap, if_neg hqX] using simpleFactor_le_basicCap (K := K) (h.labels q hq)) (by
    intro q hq r he
    by_cases hqX : q ≤ X
    · by_cases hrX : r ≤ X
      · simpa only [cap, if_pos hqX, if_pos hrX] using hin q hq hqX r hrX he
      · have hcompare : (basicCap r : K) ≤ basicCap (X + 1) :=
          basicCap_antitone (by omega) (by omega)
        simpa only [cap, if_pos hqX, if_neg hrX] using
          (mul_le_mul_of_nonneg_left hcompare (zero_le_one.trans (one_le_simpleFactor q))).trans
            (hout q hq hqX)
    · have hlt := h.parent_lt hq he
      have hrX : ¬ r ≤ X := by omega
      simpa only [cap, if_neg hqX, if_neg hrX] using
        simpleFactor_mul_basicCap_le (K := K) (h.labels q hq) (h.edge hq he).2) hp
  by_cases hpX : p ≤ X
  · simpa only [cap, if_pos hpX] using hprod
  · simp only [cap, if_neg hpX] at hprod ⊢
    exact hprod.trans (basicCap_antitone (by omega) (by omega))

/-- The finite table and the common tail cap together bound the whole-set product. -/
theorem OrderedParent.prod_le_cutoffCaps {S : Finset ℕ} {parent : ℕ → Option ℕ}
    (h : OrderedParent S parent) {X : ℕ} (hX : 1 ≤ X) (smallCap : ℕ → K)
    (hout : ∀ q ∈ S, q ≤ X → simpleFactor q * basicCap (X + 1) ≤ smallCap q)
    (hin : ∀ q ∈ S, q ≤ X → ∀ r ≤ X, parent q = some r →
      simpleFactor q * smallCap r ≤ smallCap q) :
    (∏ p ∈ S, simpleFactor p) ≤
      ∏ l ∈ leaves S parent, if l ≤ X then smallCap l else basicCap (X + 1) :=
  h.prod_le_leafCaps _ fun _ hl _ hp => hp.prod_le_cutoffCap h hX smallCap hout hin
    (mem_leaves.mp hl).1

end Abundancy

end Erdos1052ChildPaths
