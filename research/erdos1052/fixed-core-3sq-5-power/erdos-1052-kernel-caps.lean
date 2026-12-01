import «erdos-1052-all-exponents»
import Mathlib.Tactic.Eval

/-!
# Kernel replay of the fixed-core graph caps

Evaluation supplies literal candidate lists for the graph computations. Each list equality
and each rational comparison has a separate kernel proof.
-/

namespace Erdos1052FixedCore

set_option maxHeartbeats 0
set_option maxRecDepth 200000

private def baseConfig : CapConfig := ⟨4096, 13, 2, none, [], none⟩

private def baseEligible (p : ℕ) : Bool :=
  decide (5 < p ∧ Nat.minFac p = p ∧ (p + 1).factorization 3 ≤ 2) &&
  decide (simpleChildren p).Nodup

private theorem eligible_base : eligible baseConfig = baseEligible := by
  funext p
  have hall : (simpleChildren p).all (fun _ => true) = true :=
    List.all_eq_true.mpr (fun _ _ => rfl)
  by_cases hp : 5 < p
  · have htwo : 2 ≤ p := by omega
    simp [eligible, baseConfig, baseEligible, Nat.prime_def_minFac, hp, htwo, hall]
  · simp [eligible, baseConfig, baseEligible, hp]

private def baseVertices : List ℕ := eval% ((List.range 4097).filter baseEligible)

private theorem baseVertices_checked : vertices baseConfig = baseVertices := by
  rw [vertices, eligible_base]
  decide +kernel

private theorem cutoff_range :
    (List.range 4097).filter (fun p => decide (p ≤ 1024)) = List.range 1025 := by
  decide +kernel

private def forcedPrimesAllowed (p : ℕ) : Bool :=
  decide (p ∉ ([7, 13] : List ℕ)) &&
    (simpleChildren p).all (fun q => decide (q ∉ ([7, 13] : List ℕ)))

private def forcedSixNodes : List ℕ := baseVertices.filter forcedPrimesAllowed

private theorem vertices_forced_six : vertices forcedBinarySixConfig = forcedSixNodes := by
  unfold forcedSixNodes
  rw [← baseVertices_checked, vertices, vertices, List.filter_filter]
  congr 1
  funext p
  apply Bool.eq_iff_iff.mpr
  simp [eligible, forcedBinarySixConfig, baseConfig, forcedPrimesAllowed, List.all_eq_true,
    and_assoc, and_left_comm, and_comm]

private def forcedTwoNodes : List ℕ := baseVertices.filter fun p =>
  decide (p ≤ 1024 ∧ (p + 1).factorization 5 ≤ 1) && forcedPrimesAllowed p

private theorem vertices_forced_two : vertices forcedCoreTwoConfig = forcedTwoNodes := by
  unfold forcedTwoNodes
  rw [← baseVertices_checked]
  change (List.range 1025).filter (eligible forcedCoreTwoConfig) =
    ((List.range 4097).filter (eligible baseConfig)).filter _
  rw [← cutoff_range, List.filter_filter, List.filter_filter]
  congr 1
  funext p
  apply Bool.eq_iff_iff.mpr
  simp [eligible, forcedCoreTwoConfig, baseConfig, forcedPrimesAllowed, List.all_eq_true,
    and_assoc, and_left_comm, and_comm]

private def pairedNodes (p q : ℕ) : List ℕ :=
  baseVertices.filter (fun r => decide (r % 3 = 1 ∨ r ∈ [p, q]))

private def pairConfig (p q : ℕ) : CapConfig := ⟨4096, 13, 2, none, [], some [p, q]⟩

private theorem vertices_paired (p q : ℕ) : vertices (pairConfig p q) = pairedNodes p q := by
  unfold pairedNodes
  rw [← baseVertices_checked, vertices, vertices, List.filter_filter]
  congr 1
  funext r
  apply Bool.eq_iff_iff.mpr
  simp [eligible, baseConfig, pairConfig, List.all_eq_true, and_left_comm, and_comm]

private def ordinaryNodes : List ℕ := baseVertices.filter fun p =>
  decide (p ≤ 1024 ∧ (p + 1).factorization 3 = 0 ∧ p % 3 = 1)

private theorem vertices_ordinary : vertices ordinaryResidualConfig = ordinaryNodes := by
  unfold ordinaryNodes
  rw [← baseVertices_checked]
  change (List.range 1025).filter (eligible ordinaryResidualConfig) =
    ((List.range 4097).filter (eligible baseConfig)).filter _
  rw [← cutoff_range, List.filter_filter, List.filter_filter]
  congr 1
  funext p
  apply Bool.eq_iff_iff.mpr
  by_cases hzero : (p + 1).factorization 3 = 0 <;>
    simp [eligible, ordinaryResidualConfig, baseConfig, List.all_eq_true, hzero, and_assoc,
      and_left_comm, and_comm]

/-- Reduce the graph with the separately checked literal list of eligible vertices. -/
local macro "check_graph_cap " nodesEq:term : tactic =>
  `(tactic|
    first
    | unfold graphCap tableFreeLeaves tableOptions tableChargedLeaves smallOption pathBound
      rw [($nodesEq)]
      decide +kernel)

/-- Ordinary table with both exceptional path factors. -/
theorem ordinary_graph_cap :
    graphCap ordinaryResidualConfig * (8 / 7 : ℚ) * (108 / 105) < 17951 / 10000 := by
  have hnodes : vertices ordinaryResidualConfig = (eval% ordinaryNodes) :=
    vertices_ordinary.trans (by decide +kernel)
  check_graph_cap hnodes

/-- Weighted graph cap after forcing 7 and 13 when the exponent of 5 is two. -/
theorem forced_core_two_graph_cap : graphCap forcedCoreTwoConfig < 171 / 100 := by
  have hnodes : vertices forcedCoreTwoConfig = (eval% forcedTwoNodes) :=
    vertices_forced_two.trans (by decide +kernel)
  check_graph_cap hnodes

/-- Weighted graph cap for binary exponent six and exponent of 5 at least six. -/
theorem forced_binary_six_graph_cap : graphCap forcedBinarySixConfig < 177 / 100 := by
  have hnodes : vertices forcedBinarySixConfig = (eval% forcedSixNodes) :=
    vertices_forced_six.trans (by decide +kernel)
  check_graph_cap hnodes

local macro "check_pair_cap " p:num "," q:num : tactic =>
  `(tactic|
    first
    | have hnodes : vertices (pairConfig $p $q) = (eval% pairedNodes $p $q) :=
        (vertices_paired $p $q).trans (by decide +kernel)
      check_graph_cap hnodes)

private theorem pair_11_23 : graphCap (pairConfig 11 23) < 891 / 500 := by
  check_pair_cap 11, 23

private theorem pair_11_29 : graphCap (pairConfig 11 29) < 891 / 500 := by
  check_pair_cap 11, 29

private theorem pair_11_41 : graphCap (pairConfig 11 41) < 891 / 500 := by
  check_pair_cap 11, 41

private theorem pair_11_47 : graphCap (pairConfig 11 47) < 891 / 500 := by
  check_pair_cap 11, 47

private theorem pair_23_29 : graphCap (pairConfig 23 29) < 891 / 500 := by
  check_pair_cap 23, 29

private theorem pair_23_41 : graphCap (pairConfig 23 41) < 891 / 500 := by
  check_pair_cap 23, 41

private theorem pair_23_47 : graphCap (pairConfig 23 47) < 891 / 500 := by
  check_pair_cap 23, 47

private theorem pair_29_41 : graphCap (pairConfig 29 41) < 891 / 500 := by
  check_pair_cap 29, 41

private theorem pair_29_47 : graphCap (pairConfig 29 47) < 891 / 500 := by
  check_pair_cap 29, 47

private theorem pair_41_47 : graphCap (pairConfig 41 47) < 891 / 500 := by
  check_pair_cap 41, 47

/-- All ten small exceptional pairs satisfy the same strict cap. -/
theorem paired_graph_cap (p q : ℕ) (hp : p ∈ smallExceptionalPrimes)
    (hq : q ∈ smallExceptionalPrimes) (hpq : p < q) :
    graphCap ⟨4096, 13, 2, none, [], some [p, q]⟩ < 891 / 500 := by
  simp only [smallExceptionalPrimes, Finset.mem_insert, Finset.mem_singleton] at hp hq
  rcases hp with rfl | rfl | rfl | rfl | rfl <;>
    rcases hq with rfl | rfl | rfl | rfl | rfl <;> try omega
  · exact pair_11_23
  · exact pair_11_29
  · exact pair_11_41
  · exact pair_11_47
  · exact pair_23_29
  · exact pair_23_41
  · exact pair_23_47
  · exact pair_29_41
  · exact pair_29_47
  · exact pair_41_47

/-- Numerical certificate for the full exponent split. -/
theorem fixed_core_cap_bounds : FixedCoreCapBounds :=
  ⟨ordinary_graph_cap, paired_graph_cap, forced_core_two_graph_cap, forced_binary_six_graph_cap⟩

/-- Exclude all completions with odd core 3² · 5ᵉ when e ≥ 2. -/
theorem no_perfect_fixed_core_completion {a e : ℕ} {S : Finset ℕ}
    (he : 2 ≤ e) (hS : ∀ p ∈ S, SimplePrime p) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) :=
  no_perfect_completion_of_cap_bounds fixed_core_cap_bounds he hS

/-- Exclude unitary perfect numbers with these exact prime exponents. -/
theorem no_unitary_perfect_fixed_core {n e : ℕ}
    (he : 2 ≤ e) (hn3 : n.factorization 3 = 2) (hn5 : n.factorization 5 = e)
    (hother : ∀ p : ℕ, SimplePrime p → n.factorization p ≤ 1) :
    ¬ Erdos1052.IsUnitaryPerfect n :=
  no_unitary_perfect_of_exact_core fixed_core_cap_bounds he hn3 hn5 hother

#print axioms ordinary_graph_cap
#print axioms paired_graph_cap
#print axioms forced_core_two_graph_cap
#print axioms forced_binary_six_graph_cap
#print axioms no_unitary_perfect_fixed_core

end Erdos1052FixedCore

