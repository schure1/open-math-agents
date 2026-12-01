import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Exact rational comparisons for the Erdős 1052 fixed-core proof

The graph and cost packing below are the finite computation in the proof note.
-/

namespace Erdos1052FixedCore

/-- Finite candidate graph constraints and tail cutoff. -/
structure CapConfig where
  cutoff : ℕ
  firstOmittedMersenne : ℕ
  remainingThree : ℕ
  remainingFive : Option ℕ
  forced : List ℕ := []
  exceptions : Option (List ℕ) := none

/-- Prime factors of the successor outside the core, with their multiplicities. -/
def simpleChildren (p : ℕ) : List ℕ :=
  (p + 1).primeFactorsList.filter (· > 5)

theorem mem_simpleChildren_iff {p q : ℕ} :
    q ∈ simpleChildren p ↔ 5 < q ∧ q.Prime ∧ q ∣ p + 1 := by
  rw [simpleChildren, List.mem_filter, Nat.mem_primeFactorsList (by omega : p + 1 ≠ 0)]
  simp [and_comm]

/-- Test the local conditions for a simple vertex. -/
def eligible (cfg : CapConfig) (p : ℕ) : Bool :=
  decide (5 < p ∧ p.Prime ∧ p ∉ cfg.forced ∧
    (p + 1).factorization 3 ≤ cfg.remainingThree) &&
  (match cfg.remainingFive with
   | none => true
   | some budget => decide ((p + 1).factorization 5 ≤ budget)) &&
  (match cfg.exceptions with
   | none => true
   | some exceptions => decide (p % 3 = 1 ∨ p ∈ exceptions)) &&
  (simpleChildren p).all (fun q => decide (q ∉ cfg.forced)) &&
  decide (simpleChildren p).Nodup

/-- Contribution of a simple prime to the abundancy product. -/
def abundance (p : ℕ) : ℚ := 1 + 1 / (p : ℚ)

private lemma abundance_eq_ratio {p : ℕ} (hp : 0 < p) :
    abundance p = ((p : ℚ) + 1) / (p : ℚ) := by
  have hp' : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne'
  simp only [abundance, add_div, div_self hp']

/-- Common telescoping cap for vertices beyond the finite cutoff. -/
def outsideCap (cfg : CapConfig) : ℚ :=
  ((cfg.cutoff : ℚ) + 2) / (cfg.cutoff : ℚ)

/-- The admitted vertices at or below the cutoff. -/
def vertices (cfg : CapConfig) : List ℕ :=
  (List.range (cfg.cutoff + 1)).filter (eligible cfg)

/-- Telescoping cap for an upward path starting at p. -/
def fullPathBound (p : ℕ) : ℚ := ((p : ℚ) + 1) / ((p : ℚ) - 1)

private def refinedPathBound (cfg : CapConfig) (nodes : List ℕ) : ℕ → ℕ → ℚ
  | 0, p => fullPathBound p
  | depth + 1, p =>
    let parents := nodes.filter fun q => decide (p ∣ q + 1)
    let next := parents.foldl
      (fun upper q => max upper (refinedPathBound cfg nodes depth q)) (outsideCap cfg)
    abundance p * next

/-- The three-step refinement of the elementary telescoping bound. -/
def pathBound (cfg : CapConfig) (p : ℕ) : ℚ :=
  refinedPathBound cfg (vertices cfg) 3 p

/-- Paths grow by at least the prime-successor lower bound and use admitted small parents. -/
def AdmittedPath (cfg : CapConfig) : ℕ → List ℕ → Prop
  | p, [] => 2 ≤ p
  | p, q :: tail => 2 ≤ p ∧ 2 * p ≤ q + 1 ∧ p ∣ q + 1 ∧
    (q ≤ cfg.cutoff → eligible cfg q = true) ∧ AdmittedPath cfg q tail

private lemma path_start_ge_two {cfg : CapConfig} {p : ℕ} {tail : List ℕ}
    (h : AdmittedPath cfg p tail) : 2 ≤ p := by
  cases tail with
  | nil => exact h
  | cons _ _ => exact h.1

private lemma abundance_nonneg (p : ℕ) : 0 ≤ abundance p := by
  unfold abundance
  positivity

private lemma abundance_le_fullPathBound {p : ℕ} (hp : 2 ≤ p) :
    abundance p ≤ fullPathBound p := by
  have hp' : (2 : ℚ) ≤ p := by exact_mod_cast hp
  have hp0 : (0 : ℚ) < p := by linarith
  have hp1 : (0 : ℚ) < (p : ℚ) - 1 := by linarith
  rw [abundance_eq_ratio (by omega)]
  unfold fullPathBound
  apply (div_le_div_iff₀ hp0 hp1).2
  nlinarith

private lemma step_bound {p q : ℕ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hstep : 2 * p ≤ q + 1) :
    abundance p * fullPathBound q ≤ fullPathBound p := by
  have hp' : (2 : ℚ) ≤ p := by exact_mod_cast hp
  have hq' : (2 : ℚ) ≤ q := by exact_mod_cast hq
  have hstep' : 2 * (p : ℚ) ≤ (q : ℚ) + 1 := by exact_mod_cast hstep
  have hp0 : (0 : ℚ) < p := by linarith
  have hp1 : (0 : ℚ) < (p : ℚ) - 1 := by linarith
  have hq1 : (0 : ℚ) < (q : ℚ) - 1 := by linarith
  have hprod : 0 ≤ ((p : ℚ) + 1) * ((q : ℚ) + 1 - 2 * (p : ℚ)) :=
    mul_nonneg (by positivity) (by linarith)
  rw [abundance_eq_ratio (by omega)]
  unfold fullPathBound
  field_simp [hp0.ne', hp1.ne', hq1.ne']
  nlinarith only [hprod]

/-- Every admitted path is bounded by the unrestricted telescoping cap. -/
theorem fullPathBound_sound {cfg : CapConfig} {p : ℕ} {tail : List ℕ}
    (h : AdmittedPath cfg p tail) :
    abundance p * (tail.map abundance).prod ≤ fullPathBound p := by
  induction tail generalizing p with
  | nil => simpa using abundance_le_fullPathBound (path_start_ge_two h)
  | cons q tail ih =>
    obtain ⟨hp, hstep, _, _, hqt⟩ := h
    simpa only [List.map_cons, List.prod_cons] using
      (mul_le_mul_of_nonneg_left (ih hqt) (abundance_nonneg p)).trans
        (step_bound hp (path_start_ge_two hqt) hstep)

private lemma one_le_outside {cfg : CapConfig} (hc : 0 < cfg.cutoff) :
    1 ≤ outsideCap cfg := by
  have hc' : (0 : ℚ) < cfg.cutoff := by exact_mod_cast hc
  unfold outsideCap
  exact (le_div_iff₀ hc').2 (by linarith)

theorem fullPathBound_le_outsideCap {cfg : CapConfig} {q : ℕ} (hc : 0 < cfg.cutoff)
    (hq : cfg.cutoff < q) : fullPathBound q ≤ outsideCap cfg := by
  have hc' : (0 : ℚ) < cfg.cutoff := by exact_mod_cast hc
  have hq' : (cfg.cutoff : ℚ) + 1 ≤ q := by exact_mod_cast hq
  have hq1 : (0 : ℚ) < (q : ℚ) - 1 := by linarith
  unfold fullPathBound outsideCap
  apply (div_le_div_iff₀ hq1 hc').2
  nlinarith

private lemma fold_max_initial (xs : List ℕ) (f : ℕ → ℚ) (initial : ℚ) :
    initial ≤ xs.foldl (fun z q => max z (f q)) initial := by
  induction xs generalizing initial with
  | nil => exact le_rfl
  | cons q xs ih => exact (le_max_left _ _).trans (ih _)

private lemma fold_max_mem {xs : List ℕ} {p : ℕ} (hp : p ∈ xs)
    (f : ℕ → ℚ) (initial : ℚ) :
    f p ≤ xs.foldl (fun z q => max z (f q)) initial := by
  induction xs generalizing initial with
  | nil => simp at hp
  | cons q xs ih =>
    rcases List.mem_cons.mp hp with rfl | hpx
    · exact (le_max_right _ _).trans (fold_max_initial xs f _)
    · exact ih hpx _

private lemma refined_bound_sound {cfg : CapConfig} {p : ℕ} {tail : List ℕ}
    (hc : 0 < cfg.cutoff) (h : AdmittedPath cfg p tail) (depth : ℕ) :
    abundance p * (tail.map abundance).prod ≤ refinedPathBound cfg (vertices cfg) depth p := by
  induction depth generalizing p tail with
  | zero => exact fullPathBound_sound h
  | succ depth ih =>
    rw [refinedPathBound]
    cases tail with
    | nil =>
      simp only [List.map_nil, List.prod_nil]
      exact mul_le_mul_of_nonneg_left ((one_le_outside hc).trans (fold_max_initial _ _ _))
        (abundance_nonneg p)
    | cons q tail =>
      obtain ⟨_, _, hd, hsmall, htail⟩ := h
      simp only [List.map_cons, List.prod_cons]
      apply mul_le_mul_of_nonneg_left _ (abundance_nonneg p)
      by_cases hq : q ≤ cfg.cutoff
      · have hmem : q ∈ (vertices cfg).filter (fun r => decide (p ∣ r + 1)) := by
          simp [vertices, hq, hsmall hq, hd]
        exact (ih htail).trans (fold_max_mem hmem _ _)
      · exact (fullPathBound_sound htail).trans
          ((fullPathBound_le_outsideCap hc (by omega)).trans (fold_max_initial _ _ _))

/-- A path uses at most its three-step finite cap, including unrestricted continuation beyond
the cutoff. -/
theorem pathBound_sound {cfg : CapConfig} {p : ℕ} {tail : List ℕ}
    (hc : 0 < cfg.cutoff) (h : AdmittedPath cfg p tail) :
    abundance p * (tail.map abundance).prod ≤ pathBound cfg p :=
  refined_bound_sound hc h 3

/-- A path entirely beyond the cutoff is covered by the common outside cap. -/
theorem pathBound_above_cutoff {cfg : CapConfig} {p : ℕ} {tail : List ℕ}
    (hc : 0 < cfg.cutoff) (hp : cfg.cutoff < p) (h : AdmittedPath cfg p tail) :
    abundance p * (tail.map abundance).prod ≤ outsideCap cfg :=
  (fullPathBound_sound h).trans (fullPathBound_le_outsideCap hc hp)

/-- The finite path cap is at least one when the cutoff is positive. -/
theorem one_le_pathBound {cfg : CapConfig} (hc : 0 < cfg.cutoff) (p : ℕ) :
    (1 : ℚ) ≤ pathBound cfg p := by
  have hp : (1 : ℚ) ≤ abundance p := by
    unfold abundance
    exact le_add_of_nonneg_right (by positivity)
  rw [pathBound, refinedPathBound]
  exact one_le_mul_of_one_le_of_one_le hp
    ((one_le_outside hc).trans (fold_max_initial _ _ _))

/-- The leaf's charges, omitting the five-coordinate when that budget is unavailable. -/
def costs (cfg : CapConfig) (p : ℕ) : ℕ × ℕ :=
  ((p + 1).factorization 3, if cfg.remainingFive.isSome then (p + 1).factorization 5 else 0)

/-- The rectangle of valuation budgets for the finite table. -/
def graphBudget (cfg : CapConfig) : ℕ × ℕ :=
  (cfg.remainingThree, cfg.remainingFive.getD 0)

private def states (cfg : CapConfig) : List (ℕ × ℕ) :=
  (List.range (cfg.remainingThree + 1)).flatMap fun i =>
    (List.range (cfg.remainingFive.getD 0 + 1)).map fun j => (i, j)

/-- Bounds from the list of charged leaves and the entries for leaves above the cutoff. -/
def knapsack (cfg : CapConfig) (options : List ((ℕ × ℕ) × ℚ)) : ℚ :=
  let table := options.foldl (fun table (cost, prize) =>
    table.map fun (key, value) =>
      let remaining := (key.1 - cost.1, key.2 - cost.2)
      if cost.1 ≤ key.1 ∧ cost.2 ≤ key.2 then
        (key, max value (prize * (table.lookup remaining).getD 0))
      else (key, value))
    ((states cfg).map fun key => (key, (1 : ℚ)))
  (table.lookup (cfg.remainingThree, cfg.remainingFive.getD 0)).getD 0

/-- Uniform Mersenne path bound for exponents starting at the first omitted one. -/
def mersenneTail (cfg : CapConfig) : ℚ :=
  1 / (1 - 8 / (3 * ((2 : ℚ)^cfg.firstOmittedMersenne - 2)))

/-- All exponent pairs for the non-Mersenne shapes checked below the cutoff. -/
def checkedShapeIndices (cfg : CapConfig) : List (ℕ × ℕ) :=
  let indices := (List.range (Nat.log2 (cfg.cutoff + 1) + 1)).map (· + 1)
  indices.flatMap fun t => (indices.filter fun j =>
    decide ((t + j) % 2 = 1 ∧ 2^t * 5^j ≤ cfg.cutoff + 1)).map fun j => (t, j)

/-- Sum of the reciprocals of the checked non-Mersenne shapes. -/
def checkedShapeMass (cfg : CapConfig) : ℚ :=
  ((checkedShapeIndices cfg).map fun z => 1 / ((2^z.1 * 5^z.2 : ℕ) : ℚ)).sum

/-- Uniform non-Mersenne path bound after subtracting the enumerated small leaf shapes. -/
def nonMersenneTail (cfg : CapConfig) : ℚ :=
  1 / (1 - 2 * outsideCap cfg * (7/72 - checkedShapeMass cfg))

/-- Table labels eligible to occur as leaves and spend no budget. -/
def tableFreeLeaves (cfg : CapConfig) : List ℕ :=
  ((vertices cfg).filter fun p => (simpleChildren p).isEmpty).filter fun p =>
    decide (costs cfg p = (0, 0))

/-- Table labels eligible to occur as leaves and spend a valuation budget. -/
def tableChargedLeaves (cfg : CapConfig) : List ℕ :=
  ((vertices cfg).filter fun p => (simpleChildren p).isEmpty).filter fun p =>
    decide (costs cfg p ≠ (0, 0))

/-- An admitted small charged leaf's costs and path cap. -/
def smallOption (cfg : CapConfig) (p : ℕ) : (ℕ × ℕ) × ℚ :=
  (costs cfg p, pathBound cfg p)

/-- The number of entries supplied for a particular positive cost beyond the cutoff. -/
def omittedCopies (cfg : CapConfig) (cost : ℕ × ℕ) : ℕ :=
  min (if cost.1 = 0 then cfg.remainingFive.getD 0 else cfg.remainingThree / cost.1)
      (if cost.2 = 0 then cfg.remainingThree else cfg.remainingFive.getD 0 / cost.2)

/-- Entries for above-cutoff charged leaves. The exception-only table needs no such entries. -/
def omittedOptions (cfg : CapConfig) : List ((ℕ × ℕ) × ℚ) :=
  if cfg.exceptions.isSome ∧ cfg.remainingFive.isNone then [] else
    ((states cfg).filter (· ≠ (0, 0))).flatMap fun cost =>
      List.replicate (omittedCopies cfg cost) (cost, outsideCap cfg)

/-- The two kinds of charged entries in the exact finite budget calculation. -/
def tableOptions (cfg : CapConfig) : List ((ℕ × ℕ) × ℚ) :=
  (tableChargedLeaves cfg).map (smallOption cfg) ++ omittedOptions cfg

/-- The aggregate product cap computed by the certificate. -/
def graphCap (cfg : CapConfig) : ℚ :=
  let tail := if cfg.remainingFive.isNone then nonMersenneTail cfg else 1
  (cfg.forced.map abundance).prod * ((tableFreeLeaves cfg).map (pathBound cfg)).prod *
    knapsack cfg (tableOptions cfg) *
    mersenneTail cfg * tail

private def ordinaryConfig : CapConfig := ⟨1024, 11, 0, none, [], some []⟩

private def exceptionalPairs : List (List ℕ) :=
  let primes := [11, 23, 29, 41, 47]
  primes.flatMap fun p => (primes.filter (p < ·)).map fun q => [p, q]

private def pairedConfig (pair : List ℕ) : CapConfig :=
  ⟨4096, 13, 2, none, [], some pair⟩

private def forcedSevenThirteen (budgetFive : Option ℕ) : CapConfig :=
  if budgetFive.isSome then ⟨1024, 11, 2, budgetFive, [7, 13], none⟩
  else ⟨4096, 13, 2, none, [7, 13], none⟩

-- Replay the graph computations as executable checks; they introduce no theorem axioms.
#guard graphCap ordinaryConfig * (8 / 7 : ℚ) * (108 / 105) < 17951 / 10000
#guard (exceptionalPairs.map fun pair => decide (graphCap (pairedConfig pair) < (891/500 : ℚ))).all id
#guard graphCap (forcedSevenThirteen (some 1)) < (171/100 : ℚ)
#guard graphCap (forcedSevenThirteen none) < (177/100 : ℚ)

/-- The rational thresholds used in the graph checks have the required ordering. -/
theorem numeric_thresholds :
    (17951 / 10000 : ℚ) < 23040 / 12833 ∧
    (891 / 500 : ℚ) < 23040 / 12833 ∧
    (171 / 100 : ℚ) < 960 / 559 ∧
    (177 / 100 : ℚ) < 180000 / 101569 := by
  norm_num

#print axioms numeric_thresholds
#print axioms pathBound_sound

end Erdos1052FixedCore
