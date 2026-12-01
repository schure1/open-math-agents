import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Data.List.Fold
import Mathlib.Data.List.Perm.Subperm

/-!
The two-coordinate leaf-budget table. Options are list entries so repeated
costs and prizes can be used only as many times as they occur.
-/

namespace Erdos1052FixedCore.LeafPacking

abbrev Budget := ℕ × ℕ
abbrev LeafOption := Budget × ℚ

def Fits (used available : Budget) : Prop :=
  used.1 ≤ available.1 ∧ used.2 ≤ available.2

instance (used available : Budget) : Decidable (Fits used available) :=
  inferInstanceAs (Decidable (used.1 ≤ available.1 ∧ used.2 ≤ available.2))

def remainder (available used : Budget) : Budget :=
  (available.1 - used.1, available.2 - used.2)

def cost (options : List LeafOption) : Budget :=
  ((options.map fun row => row.1.1).sum, (options.map fun row => row.1.2).sum)

def prize (options : List LeafOption) : ℚ :=
  (options.map Prod.snd).prod

private def step (previous : Budget → ℚ) (row : LeafOption) (key : Budget) : ℚ :=
  if Fits row.1 key then
    max (previous key) (row.2 * previous (remainder key row.1))
  else
    previous key

private def functional (options : List LeafOption) : Budget → ℚ :=
  options.foldr (fun row previous => step previous row) (fun _ => 1)

private theorem functional_upper {selection options : List LeafOption}
    (hsub : selection.Sublist options) (key : Budget) (hfit : Fits (cost selection) key)
    (hnonneg : ∀ row ∈ selection, 0 ≤ row.2) :
    prize selection ≤ functional options key := by
  induction hsub generalizing key with
  | slnil => simp [prize, functional]
  | @cons selected options row hsub ih =>
    calc
      prize selected ≤ functional options key := ih key hfit hnonneg
      _ ≤ functional (row :: options) key := by
        by_cases h : Fits row.1 key
        · simp only [functional, List.foldr_cons, step, if_pos h]
          exact le_max_left _ _
        · simp [functional, step, h]
  | @cons_cons selected options row hsub ih =>
    have h₁ : row.1.1 + (cost selected).1 ≤ key.1 := by
      simpa [Fits, cost] using hfit.1
    have h₂ : row.1.2 + (cost selected).2 ≤ key.2 := by
      simpa [Fits, cost] using hfit.2
    have hrow : Fits row.1 key := ⟨by omega, by omega⟩
    have hrest : Fits (cost selected) (remainder key row.1) := by
      exact ⟨by simp [remainder]; omega, by simp [remainder]; omega⟩
    have hsel := ih (remainder key row.1) hrest
      (fun entry hentry => hnonneg entry (List.mem_cons_of_mem _ hentry))
    have hprize := hnonneg row (List.mem_cons_self ..)
    simp only [prize, List.map_cons, List.prod_cons, functional, List.foldr_cons, step, if_pos hrow]
    exact (mul_le_mul_of_nonneg_left hsel hprize).trans (le_max_right _ _)

private abbrev Table := List (Budget × ℚ)

private def tabulateStep (previous : Table) (row : LeafOption) : Table :=
  previous.map fun (key, value) =>
    if Fits row.1 key then
      (key, max value (row.2 * (previous.lookup (remainder key row.1)).getD 0))
    else
      (key, value)

def states (budget : Budget) : List Budget :=
  (List.range (budget.1 + 1)).flatMap fun i =>
    (List.range (budget.2 + 1)).map fun j => (i, j)

def tabulated (budget : Budget) (options : List LeafOption) : ℚ :=
  let table := options.foldl tabulateStep ((states budget).map fun key => (key, (1 : ℚ)))
  (table.lookup budget).getD 0

private theorem mem_states (budget key : Budget) : key ∈ states budget ↔ Fits key budget := by
  rcases key with ⟨i, j⟩
  simp [states, Fits, Nat.lt_succ_iff]

private theorem lookup_map_value (table : Table) (f : Budget → ℚ → ℚ) (key : Budget) :
    (table.map fun row => (row.1, f row.1 row.2)).lookup key =
      (table.lookup key).map (f key) := by
  induction table with
  | nil => rfl
  | cons row rest ih =>
    rcases row with ⟨j, value⟩
    by_cases h : key = j
    · subst j
      simp [List.lookup]
    · have hb : (key == j) = false := beq_eq_false_iff_ne.mpr h
      simp [List.lookup, hb, ih]

private theorem lookup_initial (keys : List Budget) (key : Budget) (hkey : key ∈ keys) :
    (keys.map fun j => (j, (1 : ℚ))).lookup key = some 1 := by
  induction keys with
  | nil => simp at hkey
  | cons j rest ih =>
    by_cases h : key = j
    · subst j
      simp
    · have hr : key ∈ rest := (List.mem_cons.mp hkey).resolve_left h
      have hb : (key == j) = false := beq_eq_false_iff_ne.mpr h
      simp [List.lookup, hb, ih hr]

private theorem remainder_fits {key budget : Budget} (row : LeafOption)
    (hk : Fits key budget) :
    Fits (remainder key row.1) budget :=
  ⟨(Nat.sub_le ..).trans hk.1, (Nat.sub_le ..).trans hk.2⟩

private theorem lookup_fold (options : List LeafOption) (budget : Budget) (table : Table)
    (previous : Budget → ℚ) (h : ∀ key, Fits key budget → table.lookup key = some (previous key))
    (key : Budget) (hkey : Fits key budget) :
    (options.foldl tabulateStep table).lookup key =
      some ((options.foldl step previous) key) := by
  induction options generalizing table previous with
  | nil => exact h key hkey
  | cons row options ih =>
    simp only [List.foldl_cons]
    apply ih
    intro j hj
    let f (k : Budget) (value : ℚ) : ℚ :=
      if Fits row.1 k then
        max value (row.2 * (table.lookup (remainder k row.1)).getD 0)
      else
        value
    have heq : tabulateStep table row = table.map (fun entry => (entry.1, f entry.1 entry.2)) := by
      unfold tabulateStep
      apply List.map_congr_left
      intro entry _
      rcases entry with ⟨k, v⟩
      by_cases hfit : Fits row.1 k <;> simp [f, hfit]
    rw [heq, lookup_map_value table f j, h j hj]
    simp only [Option.map_some, f, step, h _ (remainder_fits row hj), Option.getD_some]

/-- Any combination of available leaf options within the two budgets is bounded
by the tabulated rational cap. The sublist records each option's multiplicity. -/
theorem prize_le_tabulated {selection options : List LeafOption}
    (hsub : selection.Sublist options) (budget : Budget) (hfit : Fits (cost selection) budget)
    (hnonneg : ∀ row ∈ selection, 0 ≤ row.2) :
    prize selection ≤ tabulated budget options := by
  have hfitRev : Fits (cost selection.reverse) budget := by
    simpa [cost, Fits, List.map_reverse, List.sum_reverse] using hfit
  have hRev := functional_upper hsub.reverse budget hfitRev (fun row hrow =>
    hnonneg row (List.mem_reverse.mp hrow))
  have hval : tabulated budget options = functional options.reverse budget := by
    simp only [tabulated, functional, List.foldr_reverse]
    have h0 (key : Budget) (hk : Fits key budget) :
        ((states budget).map (fun j => (j, (1 : ℚ)))).lookup key = some 1 :=
      lookup_initial _ key ((mem_states budget key).2 hk)
    rw [lookup_fold options budget _ (fun _ => 1) h0 budget ⟨le_rfl, le_rfl⟩]
    rfl
  rw [hval]
  simpa [prize, List.map_reverse, List.prod_reverse] using hRev

/-- The same bound for a selection listed in an arbitrary order. -/
theorem prize_le_tabulated_of_subperm {selection options : List LeafOption}
    (hsub : selection.Subperm options) (budget : Budget) (hfit : Fits (cost selection) budget)
    (hnonneg : ∀ row ∈ selection, 0 ≤ row.2) :
    prize selection ≤ tabulated budget options := by
  obtain ⟨ordered, hperm, hsub⟩ := hsub
  have heqCost : cost ordered = cost selection := by
    apply Prod.ext
    · exact (hperm.map (fun row : LeafOption => row.1.1)).sum_eq
    · exact (hperm.map (fun row : LeafOption => row.1.2)).sum_eq
  have heqPrize : prize ordered = prize selection := (hperm.map Prod.snd).prod_eq
  rw [← heqPrize]
  exact prize_le_tabulated hsub budget (by simpa only [heqCost] using hfit)
    (fun row hrow => hnonneg row (hperm.mem_iff.mp hrow))

#print axioms prize_le_tabulated_of_subperm

end Erdos1052FixedCore.LeafPacking
