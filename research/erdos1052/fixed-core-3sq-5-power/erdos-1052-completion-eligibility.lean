import «erdos-1052-fixed-core»
import «erdos-1052-path-integration»
import Mathlib.Data.List.Nodup
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Ring

/-!
# Valuation conditions for the finite completion tables

These lemmas verify the table's local vertex conditions from the unitary balance. They
also handle residual graphs obtained by removing a saturated set of forced vertices.
-/

namespace Erdos1052FixedCore

open Finset Erdos1052ChildPaths
open scoped BigOperators

/-- Valuation contributed by the successors of a given set of simple primes. -/
def successorCharge (U : Finset ℕ) (q : ℕ) : ℕ :=
  ∑ p ∈ U, (p + 1).factorization q

/-- Valuation already committed by the three prime powers and a set of forced vertices. -/
def committedCharge (a e : ℕ) (T : Finset ℕ) (q : ℕ) : ℕ :=
  (1 + 2 ^ a).factorization q + (10 : ℕ).factorization q +
    (1 + 5 ^ e).factorization q + successorCharge T q

/-- The valuation in twice the completed integer. -/
def valuationBudget (a e : ℕ) (S : Finset ℕ) (q : ℕ) : ℕ :=
  (if q = 2 then 1 else 0) +
    ((if q = 2 then a else 0) + (if q = 3 then 2 else 0) +
      (if q = 5 then e else 0) + (if q ∈ S then 1 else 0))

theorem completion_partial_charge_le {a e q : ℕ} {S T U : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hT : T ⊆ S) (hU : U ⊆ S) (hdisj : Disjoint T U) :
    committedCharge a e T q + successorCharge U q ≤ valuationBudget a e S q := by
  have hbalance := completion_valuation_balance ha he hS hperfect q
  have hle : successorCharge T q + successorCharge U q ≤ successorCharge S q := by
    rw [← show successorCharge (T ∪ U) q = successorCharge T q + successorCharge U q from
      Finset.sum_union hdisj]
    exact Finset.sum_le_sum_of_subset (union_subset hT hU)
  rw [show valuationBudget a e S q = committedCharge a e ∅ q + successorCharge S q from by
    simpa only [valuationBudget, committedCharge, successorCharge, sum_empty, add_zero,
      Nat.add_comm 1] using hbalance.symm]
  simp only [committedCharge, successorCharge, sum_empty, add_zero] at *
  omega

theorem completion_residual_three_le {a e : ℕ} {S T U : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hT : T ⊆ S) (hU : U ⊆ S) (hdisj : Disjoint T U) :
    committedCharge a e T 3 + successorCharge U 3 ≤ 2 := by
  have hn : 3 ∉ S := fun h => (hS 3 h).2.2.1 rfl
  simpa [valuationBudget, hn] using
    completion_partial_charge_le (q := 3) ha he hS hperfect hT hU hdisj

theorem completion_residual_five_le {a e : ℕ} {S T U : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hT : T ⊆ S) (hU : U ⊆ S) (hdisj : Disjoint T U) :
    committedCharge a e T 5 + successorCharge U 5 ≤ e := by
  have hn : 5 ∉ S := fun h => (hS 5 h).2.2.2 rfl
  simpa [valuationBudget, hn] using
    completion_partial_charge_le (q := 5) ha he hS hperfect hT hU hdisj

private lemma simplePrime_large {q : ℕ} (hq : SimplePrime q) : 5 < q := by
  have hbase := hq.1.two_le
  by_contra! h
  have hcases : q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 := by omega
  rcases hcases with rfl | rfl | rfl | rfl <;> norm_num [SimplePrime] at hq

private lemma simplePrime_of_large_prime {q : ℕ} (hlarge : 5 < q) (hq : q.Prime) :
    SimplePrime q :=
  ⟨hq, by omega, by omega, by omega⟩

private lemma simplePrime_mod_three {q : ℕ} (hq : SimplePrime q) :
    q % 3 = 1 ∨ q % 3 = 2 := by
  have hn : q % 3 ≠ 0 := by
    intro h
    have hd : 3 ∣ q := Nat.dvd_iff_mod_eq_zero.mpr h
    exact hq.2.2.1 ((Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 3) hq.1).mp hd).symm
  omega

private lemma successorCharge_single_le {U : Finset ℕ} {p q : ℕ} (hp : p ∈ U) :
    (p + 1).factorization q ≤ successorCharge U q :=
  Finset.single_le_sum (f := fun p => (p + 1).factorization q) (fun _ _ => Nat.zero_le _) hp

/-- The successors cannot use any simple prime with multiplicity exceeding one. -/
theorem successor_simple_charge_le_one {a e p q : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hp : p ∈ S) (hq : SimplePrime q) :
    (p + 1).factorization q ≤ 1 := by
  have hbudget := completion_partial_charge_le (q := q) ha he hS hperfect
    (empty_subset S) (Subset.rfl : S ⊆ S) (disjoint_empty_left S)
  obtain ⟨_, hq2, hq3, hq5⟩ := hq
  have hone : valuationBudget a e S q ≤ 1 := by
    by_cases hqS : q ∈ S <;> simp [valuationBudget, hq2, hq3, hq5, hqS]
  have hle := successorCharge_single_le (q := q) hp
  omega

theorem completion_simpleChildren_nodup {a e p : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hp : p ∈ S) : (simpleChildren p).Nodup := by
  apply List.nodup_iff_count_le_one.mpr
  intro q
  by_cases hq : q ∈ simpleChildren p
  · have hq' := mem_simpleChildren_iff.mp hq
    have hle := (List.filter_sublist (l := (p + 1).primeFactorsList)
      (p := fun q => decide (5 < q))).count_le (a := q)
    rw [Nat.primeFactorsList_count_eq] at hle
    exact hle.trans (successor_simple_charge_le_one ha he hS hperfect hp
      (simplePrime_of_large_prime hq'.1 hq'.2.1))
  · simp [List.count_eq_zero_of_not_mem hq]

/-- The simple children of a completion prime belong to the completion. -/
theorem completion_simpleChildren_mem {a e p q : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hp : p ∈ S) (hq : q ∈ simpleChildren p) : q ∈ S := by
  obtain ⟨hql, hqp, hqd⟩ := mem_simpleChildren_iff.mp hq
  exact successor_forces_prime ha he hS hperfect
    (simplePrime_of_large_prime hql hqp) hp (by simpa only [Nat.add_comm] using hqd)

/-- A saturated simple prime cannot have a parent among the uncharged vertices. -/
theorem completion_no_child_to_saturated {a e p q : ℕ} {S T U : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hT : T ⊆ S) (hU : U ⊆ S) (hdisj : Disjoint T U)
    (hspent : ∀ r ∈ T, 1 ≤ committedCharge a e T r)
    (hp : p ∈ U) (hq : q ∈ simpleChildren p) : q ∉ T := by
  intro hqT
  obtain ⟨_, hq2, hq3, hq5⟩ := hS q (hT hqT)
  have h := completion_partial_charge_le (q := q) ha he hS hperfect hT hU hdisj
  simp only [valuationBudget, hq2, hq3, hq5, hT hqT, if_false, if_true, zero_add] at h
  have hqd := (mem_simpleChildren_iff.mp hq).2
  have hv := (hqd.1.dvd_iff_one_le_factorization (by omega : p + 1 ≠ 0)).mp hqd.2
  have hle := successorCharge_single_le (q := q) hp
  have hpos := hspent q hqT
  omega

theorem completion_saturated_complement_closed {a e : ℕ} {S T : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hT : T ⊆ S) (hspent : ∀ r ∈ T, 1 ≤ committedCharge a e T r) :
    ∀ p ∈ S \ T, ∀ q ∈ simpleChildren p, q ∈ S \ T := by
  intro p hp q hq
  refine mem_sdiff.mpr ⟨completion_simpleChildren_mem ha he hS hperfect (mem_sdiff.mp hp).1 hq, ?_⟩
  exact completion_no_child_to_saturated ha he hS hperfect hT sdiff_subset
    (Finset.disjoint_left.mpr fun _ ht hu => (mem_sdiff.mp hu).2 ht) hspent hp hq

/-- The table's Boolean vertex test follows from the completion ledger on a residual set. -/
theorem eligible_of_completion {a e p : ℕ} {S U : Finset ℕ} {cfg : CapConfig}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hU : U ⊆ S) (h3 : successorCharge U 3 ≤ cfg.remainingThree)
    (h5 : ∀ b, cfg.remainingFive = some b → successorCharge U 5 ≤ b)
    (hallowed : ∀ xs, cfg.exceptions = some xs → ∀ r ∈ U, r % 3 = 2 → r ∈ xs)
    (hforbid : ∀ r ∈ U, r ∉ cfg.forced)
    (hnoChild : ∀ r ∈ U, ∀ q ∈ simpleChildren r, q ∉ cfg.forced)
    (hp : p ∈ U) : eligible cfg p = true := by
  have hp' := hS p (hU hp)
  have hval3 := (successorCharge_single_le (q := 3) hp).trans h3
  have hfive : (match cfg.remainingFive with
      | none => true
      | some budget => decide ((p + 1).factorization 5 ≤ budget)) = true := by
    cases hb : cfg.remainingFive with
    | none => rfl
    | some b =>
      simpa only [hb, decide_eq_true_eq] using (successorCharge_single_le (q := 5) hp).trans (h5 b hb)
  have hexception : (match cfg.exceptions with
      | none => true
      | some xs => decide (p % 3 = 1 ∨ p ∈ xs)) = true := by
    cases hx : cfg.exceptions with
    | none => rfl
    | some xs =>
      have hres : p % 3 = 1 ∨ p ∈ xs :=
        (simplePrime_mod_three hp').imp_right (hallowed xs hx p hp)
      simp [hres]
  have hc : (simpleChildren p).all (fun q => decide (q ∉ cfg.forced)) = true := by
    simp only [List.all_eq_true, decide_eq_true_eq]
    exact hnoChild p hp
  have hpLarge := simplePrime_large hp'
  have hpPrime := hp'.1
  have hpAllowed := hforbid p hp
  have hnodup := completion_simpleChildren_nodup ha he hS hperfect (hU hp)
  cases hF : cfg.remainingFive <;> cases hE : cfg.exceptions <;> simp_all [eligible]

private theorem completion_subgraph_unique_parent {a e : ℕ} {S U : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hU : U ⊆ S) :
    ∀ p ∈ U, ∀ q ∈ U, ∀ r ∈ U, p ∣ q + 1 → p ∣ r + 1 → q = r := by
  intro p hp q hq r hr hpq hpr
  exact unique_parent ha he hS hperfect (hU hp) (hU hq) (hU hr)
    (by simpa only [Nat.add_comm] using hpq) (by simpa only [Nat.add_comm] using hpr)

/-- Selecting parents by successor divisibility gives an ordered graph on each subset. -/
theorem completion_subgraph_ordered_parent {a e : ℕ} {S U : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hU : U ⊆ S) :
    OrderedParent U (parentFromSuccessor U) := by
  have hunique := completion_subgraph_unique_parent ha he hS hperfect hU
  refine ⟨fun p hp => (hS p (hU hp)).1.two_le, ?_⟩
  intro p r hp hparent
  obtain ⟨hr, hd⟩ := (parentFromSuccessor_eq_some_iff (hunique p hp)).mp hparent
  have hg := parent_growth (hS p (hU hp)) (hS r (hU hr)) (by simpa only [Nat.add_comm] using hd)
  exact ⟨hr, by omega⟩

/-- A leaf in a successor-closed residual graph has no simple child in its factorization. -/
theorem completion_leaf_iff_no_children {a e p : ℕ} {S U : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hU : U ⊆ S)
    (hclosed : ∀ r ∈ U, ∀ q ∈ simpleChildren r, q ∈ U) :
    p ∈ leaves U (parentFromSuccessor U) ↔ p ∈ U ∧ simpleChildren p = [] := by
  rw [mem_leaves_successor_iff (completion_subgraph_unique_parent ha he hS hperfect hU)]
  refine and_congr_right fun hp => ?_
  constructor
  · intro hn
    cases hs : simpleChildren p with
    | nil => rfl
    | cons q tail =>
      exfalso
      have hq : q ∈ simpleChildren p := by rw [hs]; simp
      exact hn q (hclosed p hp q hq) (mem_simpleChildren_iff.mp hq).2.2
  · intro hn q hq hd
    have hqp := hS q (hU hq)
    have hc := mem_simpleChildren_iff.mpr ⟨simplePrime_large hqp, hqp.1, hd⟩
    simp [hn] at hc

/-- Any selection of actual residual leaves fits the table budget. -/
theorem table_leaf_cost_le {cfg : CapConfig} {L U : Finset ℕ}
    (hLU : L ⊆ U) (h3 : successorCharge U 3 ≤ cfg.remainingThree)
    (h5 : ∀ b, cfg.remainingFive = some b → successorCharge U 5 ≤ b) :
    (∑ p ∈ L, (costs cfg p).1) ≤ (graphBudget cfg).1 ∧
      (∑ p ∈ L, (costs cfg p).2) ≤ (graphBudget cfg).2 := by
  constructor
  · have hsum : successorCharge L 3 ≤ successorCharge U 3 :=
      Finset.sum_le_sum_of_subset hLU
    exact hsum.trans h3
  · cases hb : cfg.remainingFive with
    | none => simp [costs, graphBudget, hb]
    | some b =>
      have hsum : successorCharge L 5 ≤ successorCharge U 5 :=
        Finset.sum_le_sum_of_subset hLU
      simpa [costs, graphBudget, successorCharge, hb] using hsum.trans (h5 b hb)

/-- Combine the actual completion graph, the eligibility test, and the finite path bound. -/
theorem completion_product_le_table_leaves {a e : ℕ} {S U : Finset ℕ} {cfg : CapConfig}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hU : U ⊆ S)
    (hcut : 0 < cfg.cutoff) (h3 : successorCharge U 3 ≤ cfg.remainingThree)
    (h5 : ∀ b, cfg.remainingFive = some b → successorCharge U 5 ≤ b)
    (hallowed : ∀ xs, cfg.exceptions = some xs → ∀ r ∈ U, r % 3 = 2 → r ∈ xs)
    (hforbid : ∀ r ∈ U, r ∉ cfg.forced)
    (hnoChild : ∀ r ∈ U, ∀ q ∈ simpleChildren r, q ∉ cfg.forced) :
    (∏ p ∈ U, abundance p) ≤ ∏ p ∈ leaves U (parentFromSuccessor U),
      if p ≤ cfg.cutoff then pathBound cfg p else fullPathBound p := by
  apply product_le_depth_three_leaf_caps_of_exterior fullPathBound hcut
    (completion_subgraph_ordered_parent ha he hS hperfect hU)
  · intro p hp r hparent
    exact ((parentFromSuccessor_eq_some_iff
      (completion_subgraph_unique_parent ha he hS hperfect hU p hp)).mp hparent).2
  · intro p hp _
    exact eligible_of_completion ha he hS hperfect hU h3 h5 hallowed hforbid hnoChild hp
  · exact fun _ _ _ => le_rfl

/-- A saturated forced list supplies its own factors and leaves the residual table problem. -/
theorem completion_forced_complement_le_table_leaves {a e : ℕ} {S : Finset ℕ} {cfg : CapConfig}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hcut : 0 < cfg.cutoff) (hnodup : cfg.forced.Nodup)
    (hT : cfg.forced.toFinset ⊆ S)
    (hspent : ∀ q ∈ cfg.forced.toFinset, 1 ≤ committedCharge a e cfg.forced.toFinset q)
    (hthree : 2 ≤ committedCharge a e cfg.forced.toFinset 3 + cfg.remainingThree)
    (hfive : ∀ b, cfg.remainingFive = some b →
      e ≤ committedCharge a e cfg.forced.toFinset 5 + b)
    (hallowed : ∀ xs, cfg.exceptions = some xs →
      ∀ r ∈ S \ cfg.forced.toFinset, r % 3 = 2 → r ∈ xs) :
    (∏ p ∈ S, abundance p) ≤ (cfg.forced.map abundance).prod *
      ∏ p ∈ leaves (S \ cfg.forced.toFinset) (parentFromSuccessor (S \ cfg.forced.toFinset)),
        if p ≤ cfg.cutoff then pathBound cfg p else fullPathBound p := by
  let T := cfg.forced.toFinset
  let U := S \ T
  have hU : U ⊆ S := sdiff_subset
  have hdisj : Disjoint T U :=
    Finset.disjoint_left.mpr fun _ ht hu => (mem_sdiff.mp hu).2 ht
  have h3 : successorCharge U 3 ≤ cfg.remainingThree := by
    have h := completion_residual_three_le ha he hS hperfect hT hU hdisj
    change committedCharge a e T 3 + successorCharge U 3 ≤ 2 at h
    change 2 ≤ committedCharge a e T 3 + cfg.remainingThree at hthree
    omega
  have h5 : ∀ b, cfg.remainingFive = some b → successorCharge U 5 ≤ b := by
    intro b hb
    have h := completion_residual_five_le ha he hS hperfect hT hU hdisj
    change committedCharge a e T 5 + successorCharge U 5 ≤ e at h
    have hc : e ≤ committedCharge a e T 5 + b := hfive b hb
    omega
  have hclosed : ∀ p ∈ U, ∀ q ∈ simpleChildren p, q ∈ U :=
    completion_saturated_complement_closed ha he hS hperfect hT hspent
  have horiginal : ∀ p ∈ U, p ∉ cfg.forced := by
    intro p hp hmem
    exact (mem_sdiff.mp hp).2 (List.mem_toFinset.mpr hmem)
  have hchild : ∀ p ∈ U, ∀ q ∈ simpleChildren p, q ∉ cfg.forced :=
    fun p hp q hq => horiginal q (hclosed p hp q hq)
  have hbound := completion_product_le_table_leaves ha he hS hperfect hU hcut h3 h5
    hallowed horiginal hchild
  have hsplit : (∏ p ∈ S, abundance p) =
      (cfg.forced.map abundance).prod * ∏ p ∈ U, abundance p := by
    rw [← List.prod_toFinset abundance hnodup, mul_comm]
    exact (Finset.prod_sdiff hT).symm
  have hf0 : 0 ≤ (cfg.forced.map abundance).prod := by
    rw [← List.prod_toFinset abundance hnodup]
    apply Finset.prod_nonneg
    intro p _
    unfold abundance
    positivity
  rw [hsplit]
  exact mul_le_mul_of_nonneg_left hbound hf0

/-- Either source of the prime 13 forces and saturates the vertices 13 and 7. -/
theorem forced_seven_thirteen_saturated {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ r ∈ S, SimplePrime r)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S))
    (hsource : 13 ∣ 1 + 2 ^ a ∨ 13 ∣ 1 + 5 ^ e) :
    ({7, 13} : Finset ℕ) ⊆ S ∧
      ∀ q ∈ ({7, 13} : Finset ℕ), 1 ≤ committedCharge a e {7, 13} q := by
  have hp13 : SimplePrime 13 := by norm_num [SimplePrime]
  have hsource13 : 1 ≤ (1 + 2 ^ a).factorization 13 + (1 + 5 ^ e).factorization 13 := by
    rcases hsource with h | h
    · have hn : 1 + (2 : ℕ)^a ≠ 0 := by rw [Nat.add_comm]; exact Nat.succ_ne_zero _
      have hval := (hp13.1.dvd_iff_one_le_factorization hn).mp h
      omega
    · have hn : 1 + (5 : ℕ)^e ≠ 0 := by rw [Nat.add_comm]; exact Nat.succ_ne_zero _
      have hval := (hp13.1.dvd_iff_one_le_factorization hn).mp h
      omega
  have h13 : 13 ∈ S := by
    by_contra hn
    have h := completion_partial_charge_le (q := 13) ha he hS hperfect
      (empty_subset S) (empty_subset S) (disjoint_empty_left ∅)
    simp [valuationBudget, committedCharge, successorCharge, hn] at h
    omega
  have h7 : 7 ∈ S := successor_forces_prime ha he hS hperfect
    (by norm_num [SimplePrime]) h13 (by decide)
  refine ⟨insert_subset_iff.mpr ⟨h7, singleton_subset_iff.mpr h13⟩, ?_⟩
  intro q hq
  rcases mem_insert.mp hq with rfl | hq
  · have hval : 1 ≤ (13 + 1 : ℕ).factorization 7 :=
      ((by decide : Nat.Prime 7).dvd_iff_one_le_factorization (by decide)).mp (by decide)
    have hsum : (13 + 1 : ℕ).factorization 7 ≤ successorCharge {7, 13} 7 :=
      successorCharge_single_le (by simp)
    unfold committedCharge
    omega
  · rw [mem_singleton] at hq
    subst q
    unfold committedCharge
    omega

/-- A successor with no simple child has prime factors among 2, 3 and 5. -/
theorem primeFactors_subset_core_of_no_children {p : ℕ} (h : simpleChildren p = []) :
    (p + 1).primeFactors ⊆ ({2, 3, 5} : Finset ℕ) := by
  intro q hq
  have hprime := Nat.prime_of_mem_primeFactors hq
  have hle : q ≤ 5 := by
    by_contra! hn
    have hchild := mem_simpleChildren_iff.mpr ⟨hn, hprime, Nat.dvd_of_mem_primeFactors hq⟩
    simp [h] at hchild
  have h2 := hprime.two_le
  have hcases : q = 2 ∨ q = 3 ∨ q = 4 ∨ q = 5 := by omega
  rcases hcases with rfl | rfl | rfl | rfl
  · decide
  · decide
  · exact ((by decide : ¬Nat.Prime 4) hprime).elim
  · decide

/-- The exact prime-power shape of a leaf successor. -/
theorem leaf_factorization {p : ℕ} (h : simpleChildren p = []) :
    p + 1 = 2 ^ (p + 1).factorization 2 * 3 ^ (p + 1).factorization 3 *
      5 ^ (p + 1).factorization 5 := by
  calc
    p + 1 = ∏ q ∈ (p + 1).primeFactors, q ^ (p + 1).factorization q :=
      (Nat.prod_factorization_pow_eq_self (by omega : p + 1 ≠ 0)).symm
    _ = ∏ q ∈ ({2, 3, 5} : Finset ℕ), q ^ (p + 1).factorization q := by
      apply Finset.prod_subset (primeFactors_subset_core_of_no_children h)
      intro q _ hq
      have hzero : (p + 1).factorization q = 0 := by
        apply Finsupp.notMem_support_iff.mp
        simpa only [Nat.support_factorization] using hq
      simp [hzero]
    _ = _ := by simp [mul_assoc]

theorem successor_binary_charge_pos {p : ℕ} (h : SimplePrime p) :
    0 < (p + 1).factorization 2 := by
  have hodd : p % 2 = 1 := by
    by_contra hn
    have hd : 2 ∣ p := Nat.dvd_iff_mod_eq_zero.mpr (by omega)
    exact h.2.1 ((Nat.prime_dvd_prime_iff_eq Nat.prime_two h.1).mp hd).symm
  have hdiv : 2 ∣ p + 1 := Nat.dvd_iff_mod_eq_zero.mpr (by omega)
  exact (Nat.prime_two.dvd_iff_one_le_factorization (by omega : p + 1 ≠ 0)).mp hdiv

theorem successor_three_charge_zero_iff {p : ℕ} (hp : SimplePrime p) :
    (p + 1).factorization 3 = 0 ↔ p % 3 = 1 := by
  constructor
  · intro hzero
    rcases simplePrime_mod_three hp with h | h
    · exact h
    · have hdiv : 3 ∣ p + 1 := Nat.dvd_iff_mod_eq_zero.mpr (by omega)
      have hv := ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization
        (by omega : p + 1 ≠ 0)).mp hdiv
      omega
  · intro h
    apply Nat.factorization_eq_zero_of_not_dvd
    intro hv
    have hu := Nat.dvd_iff_mod_eq_zero.mp hv
    omega

/-- Zero-cost leaves in the table have the power shape and parity used in the tails. -/
theorem free_leaf_shape {cfg : CapConfig} {p : ℕ} (hp : SimplePrime p)
    (hleaf : simpleChildren p = []) (hfree : costs cfg p = (0, 0)) :
    let t := (p + 1).factorization 2
    let j := (p + 1).factorization 5
    p + 1 = 2 ^ t * 5 ^ j ∧ 0 < t ∧ Odd (t + j) ∧
      (cfg.remainingFive.isSome = true → j = 0) := by
  let t := (p + 1).factorization 2
  let j := (p + 1).factorization 5
  have h3 : (p + 1).factorization 3 = 0 := congrArg Prod.fst hfree
  have hshape : p + 1 = 2 ^ t * 5 ^ j := by
    simpa [t, j, h3] using leaf_factorization hleaf
  have hp3 := (successor_three_charge_zero_iff hp).mp h3
  have hmod : p + 1 ≡ 2 ^ (t + j) [MOD 3] := by
    rw [hshape, pow_add]
    exact (Nat.ModEq.refl (2 ^ t)).mul ((by decide : 5 ≡ 2 [MOD 3]).pow j)
  have hodd : Odd (t + j) := by
    rw [Nat.odd_iff]
    by_contra h
    have hk : t + j = 2 * ((t + j) / 2) := by omega
    have hmod' : 2 ^ (t + j) ≡ 1 [MOD 3] := by
      rw [hk, pow_mul]
      simpa only [one_pow] using ((by decide : 2 ^ 2 ≡ 1 [MOD 3]).pow ((t + j) / 2))
    have hbad := hmod.trans hmod'
    change (p + 1) % 3 = 1 at hbad
    omega
  refine ⟨hshape, successor_binary_charge_pos hp, hodd, ?_⟩
  intro hfinite
  simpa [costs, hfinite, j] using congrArg Prod.snd hfree

/-- An eligible vertex above all explicitly permitted exceptions has zero ternary charge. -/
theorem high_leaf_three_zero_of_explicit_exceptions {cfg : CapConfig} {p : ℕ} {xs : List ℕ}
    (hp : SimplePrime p) (hcfg : cfg.exceptions = some xs)
    (hcut : cfg.cutoff < p) (hxs : ∀ q ∈ xs, q ≤ cfg.cutoff)
    (heligible : eligible cfg p = true) : (p + 1).factorization 3 = 0 := by
  simp only [eligible, Bool.and_eq_true] at heligible
  have ht := heligible.1.1.2
  have hmod : p % 3 = 1 ∨ p ∈ xs := by simpa [hcfg] using ht
  rcases hmod with h | h
  · exact (successor_three_charge_zero_iff hp).mpr h
  · exact ((not_le_of_gt hcut) (hxs p h)).elim

/-- The simple-prime product required by the balance. -/
def requiredAbundance (a e : ℕ) : ℚ :=
  (2 * (2 ^ a * 3 ^ 2 * 5 ^ e)) / ((1 + 2 ^ a) * 10 * (1 + 5 ^ e))

/-- An actual unitary perfect completion attains the required simple-prime product. -/
theorem completion_required_abundance {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ p ∈ S, SimplePrime p)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) :
    (∏ p ∈ S, abundance p) = requiredAbundance a e := by
  let A : ℚ := ∏ p ∈ S, (1 + (p : ℚ))
  let B : ℚ := ∏ p ∈ S, (p : ℚ)
  have hcast := congrArg (fun n : ℕ => (n : ℚ)) (completion_balance ha he hS hperfect)
  push_cast [completion] at hcast
  have hB : 0 < B := by
    apply prod_pos
    intro p hp
    exact_mod_cast (hS p hp).1.pos
  calc
    (∏ p ∈ S, abundance p) = A / B := by
      dsimp only [A, B]
      rw [← Finset.prod_div_distrib]
      apply prod_congr rfl
      intro p hp
      have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast (hS p hp).1.ne_zero
      simp [abundance, add_div, hp0, add_comm]
    _ = requiredAbundance a e := by
      unfold requiredAbundance
      apply (div_eq_div_iff hB.ne' (by positivity)).2
      calc
        A * ((1 + 2 ^ a) * 10 * (1 + 5 ^ e)) =
            ((1 + 2 ^ a) * 10 * (1 + 5 ^ e)) * A := mul_comm _ _
        _ = 2 * (2 ^ a * 3 ^ 2 * 5 ^ e * B) := hcast
        _ = 2 * (2 ^ a * 3 ^ 2 * 5 ^ e) * B := by ring

private lemma ratio_mono {x y : ℚ} (hx : 0 ≤ x) (h : x ≤ y) :
    x / (1 + x) ≤ y / (1 + y) := by
  have hy := hx.trans h
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  nlinarith only [h]

/-- The required simple-prime product increases with either exponent. -/
theorem requiredAbundance_mono {a a' e e' : ℕ} (ha : a ≤ a') (he : e ≤ e') :
    requiredAbundance a e ≤ requiredAbundance a' e' := by
  have hsep (a e : ℕ) : requiredAbundance a e =
      (9 / 5 : ℚ) * ((2 : ℚ)^a / (1 + 2 ^ a)) * ((5 : ℚ)^e / (1 + 5 ^ e)) := by
    unfold requiredAbundance
    field_simp
    ring
  simp only [hsep]
  have htwo : (2 : ℚ)^a ≤ (2 : ℚ)^a' := pow_le_pow_right₀ (by norm_num) ha
  have hf : (5 : ℚ)^e ≤ (5 : ℚ)^e' := pow_le_pow_right₀ (by norm_num) he
  have hx := ratio_mono (by positivity) htwo
  have hy := ratio_mono (by positivity) hf
  exact mul_le_mul (mul_le_mul_of_nonneg_left hx (by norm_num)) hy
    (by positivity) (by positivity)

theorem requiredAbundance_table_floors :
    requiredAbundance 10 4 = 23040 / 12833 ∧
    requiredAbundance 7 2 = 960 / 559 ∧
    requiredAbundance 6 6 = 180000 / 101569 ∧
    requiredAbundance 6 3 = 160 / 91 := by
  norm_num [requiredAbundance]

#print axioms eligible_of_completion
#print axioms completion_saturated_complement_closed
#print axioms completion_leaf_iff_no_children
#print axioms completion_product_le_table_leaves
#print axioms completion_forced_complement_le_table_leaves
#print axioms forced_seven_thirteen_saturated
#print axioms leaf_factorization
#print axioms free_leaf_shape
#print axioms high_leaf_three_zero_of_explicit_exceptions
#print axioms completion_required_abundance
#print axioms requiredAbundance_mono
#print axioms requiredAbundance_table_floors

end Erdos1052FixedCore
