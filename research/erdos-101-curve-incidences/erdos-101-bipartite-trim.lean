import Mathlib

open scoped BigOperators Classical

namespace OMA.Erdos101BipartiteTrim

noncomputable def edgesBetween {α β : Type*} (E : Finset (α × β))
    (A : Finset α) (B : Finset β) : Finset (α × β) :=
  E.filter fun e => e.1 ∈ A ∧ e.2 ∈ B

noncomputable def rightDegree {α β : Type*} (E : Finset (α × β)) (A : Finset α)
    (b : β) : ℕ :=
  (E.filter fun e => e.1 ∈ A ∧ e.2 = b).card

noncomputable def highRight {α β : Type*} (E : Finset (α × β)) (A : Finset α)
    (B : Finset β) (τ : ℝ) : Finset β :=
  B.filter fun b => τ ≤ (rightDegree E A b : ℝ)

theorem edge_count_eq_sum_right_degree {α β : Type*} (E : Finset (α × β))
    (A : Finset α) (B : Finset β) :
    ((edgesBetween E A B).card : ℝ) = ∑ b ∈ B, (rightDegree E A b : ℝ) := by
  rw [← Nat.cast_sum]
  apply Nat.cast_inj.mpr
  simpa [edgesBetween, rightDegree, Finset.filter_filter] using
    (Finset.sum_card_fiberwise_eq_card_filter (E.filter fun e => e.1 ∈ A) B Prod.snd).symm

theorem edge_count_le_card_mul_card {α β : Type*} (E : Finset (α × β))
    (A : Finset α) (B : Finset β) : (edgesBetween E A B).card ≤ A.card * B.card := by
  rw [← Finset.card_product]
  exact Finset.card_le_card fun _ h => Finset.mem_product.mpr (Finset.mem_filter.mp h).2

/-- Trimming the right side at threshold `τ` loses at most `τ * |B|` edges. Each
retained right vertex contributes at least `τ` edges into the fixed left side. -/
theorem right_degree_trim {α β : Type*} (E : Finset (α × β)) (A : Finset α)
    (B : Finset β) {τ : ℝ} (hτ : 0 ≤ τ) :
    ((edgesBetween E A B).card : ℝ) ≤ (edgesBetween E A (highRight E A B τ)).card + τ * B.card ∧
    ∀ V ⊆ highRight E A B τ, τ * V.card ≤ ((edgesBetween E A V).card : ℝ) := by
  let deg (b : β) : ℝ := rightDegree E A b
  let high := highRight E A B τ
  let low := B.filter (fun b => ¬ τ ≤ deg b)
  have hSplit : (∑ b ∈ high, deg b) + (∑ b ∈ low, deg b) = ∑ b ∈ B, deg b :=
    Finset.sum_filter_add_sum_filter_not B (fun b => τ ≤ deg b) deg
  have hLow : ∑ b ∈ low, deg b ≤ τ * B.card := by
    calc
      ∑ b ∈ low, deg b ≤ ∑ _b ∈ low, τ := Finset.sum_le_sum fun b hb =>
        le_of_lt (lt_of_not_ge (Finset.mem_filter.mp hb).2)
      _ = τ * low.card := by simp [nsmul_eq_mul, mul_comm]
      _ ≤ τ * B.card := mul_le_mul_of_nonneg_left
        (by exact_mod_cast Finset.card_le_card (Finset.filter_subset _ _)) hτ
  constructor
  · rw [edge_count_eq_sum_right_degree, edge_count_eq_sum_right_degree]
    change (∑ b ∈ B, deg b) ≤ (∑ b ∈ high, deg b) + τ * B.card
    rw [← hSplit]
    exact add_le_add le_rfl hLow
  · intro V hV
    rw [edge_count_eq_sum_right_degree]
    calc
      τ * V.card = ∑ _b ∈ V, τ := by simp [nsmul_eq_mul, mul_comm]
      _ ≤ ∑ b ∈ V, deg b := Finset.sum_le_sum fun b hb => (Finset.mem_filter.mp (hV hb)).2

/-- A quadratic density `δ` into a fixed left side allows trimming the right side to linear
minimum degree at cost at most half the edges guaranteed by that density. Every linear-sized
subset extracted from the trimmed right side retains quadratic density. -/
theorem trim_for_second_extraction {α β : Type*} (E : Finset (α × β)) (A : Finset α)
    (B : Finset β) {n : ℕ} {δ : ℝ} (hn : 0 < n) (hδ : 0 ≤ δ)
    (hA : A.card ≤ n) (hB : B.card ≤ n)
    (hDensity : δ * (n : ℝ) ^ 2 ≤ ((edgesBetween E A B).card : ℝ)) :
    let B' := highRight E A B (δ * n / 2)
    B' ⊆ B ∧ δ * n / 2 ≤ (B'.card : ℝ) ∧
      δ * (n : ℝ) ^ 2 / 2 ≤ ((edgesBetween E A B').card : ℝ) ∧
      ∀ (c : ℝ) (V : Finset β), V ⊆ B' → c * n ≤ (V.card : ℝ) →
        c * δ * (n : ℝ) ^ 2 / 2 ≤ ((edgesBetween E A V).card : ℝ) := by
  let τ : ℝ := δ * n / 2
  let B' := highRight E A B τ
  have hτ : 0 ≤ τ := by dsimp [τ]; positivity
  obtain ⟨hTrim, hRetain⟩ := right_degree_trim E A B hτ
  have hLoss : τ * (B.card : ℝ) ≤ δ * (n : ℝ) ^ 2 / 2 := by
    calc
      τ * (B.card : ℝ) ≤ τ * n := mul_le_mul_of_nonneg_left (by exact_mod_cast hB) hτ
      _ = δ * (n : ℝ) ^ 2 / 2 := by dsimp [τ]; ring
  have hDense : δ * (n : ℝ) ^ 2 / 2 ≤ ((edgesBetween E A B').card : ℝ) := by
    change ((edgesBetween E A B).card : ℝ) ≤ (edgesBetween E A B').card + τ * B.card at hTrim
    linarith only [hDensity, hTrim, hLoss]
  have hMax : ((edgesBetween E A B').card : ℝ) ≤ (n : ℝ) * B'.card := by
    exact_mod_cast (edge_count_le_card_mul_card E A B').trans (Nat.mul_le_mul_right _ hA)
  have hCard : τ ≤ (B'.card : ℝ) := by
    apply le_of_mul_le_mul_left _ (by exact_mod_cast hn : (0 : ℝ) < n)
    calc
      (n : ℝ) * τ = δ * (n : ℝ) ^ 2 / 2 := by dsimp [τ]; ring
      _ ≤ ((edgesBetween E A B').card : ℝ) := hDense
      _ ≤ (n : ℝ) * B'.card := hMax
  refine ⟨Finset.filter_subset _ _, hCard, hDense, ?_⟩
  intro c V hV hSize
  calc
    c * δ * (n : ℝ) ^ 2 / 2 = τ * (c * n) := by dsimp [τ]; ring
    _ ≤ τ * V.card := mul_le_mul_of_nonneg_left hSize hτ
    _ ≤ ((edgesBetween E A V).card : ℝ) := hRetain V hV

/-- A second extraction retaining a proportion `c` of the trimmed side leaves at least
`c * δ² * n² / 4` edges into the fixed left side. -/
theorem relative_second_extraction {α β : Type*} (E : Finset (α × β)) (A : Finset α)
    (B V : Finset β) {n : ℕ} {δ c : ℝ} (hn : 0 < n) (hδ : 0 ≤ δ) (hc : 0 ≤ c)
    (hA : A.card ≤ n) (hB : B.card ≤ n)
    (hDensity : δ * (n : ℝ) ^ 2 ≤ ((edgesBetween E A B).card : ℝ))
    (hV : V ⊆ highRight E A B (δ * n / 2))
    (hFraction : c * (highRight E A B (δ * n / 2)).card ≤ (V.card : ℝ)) :
    c * δ ^ 2 * (n : ℝ) ^ 2 / 4 ≤ ((edgesBetween E A V).card : ℝ) := by
  obtain ⟨_, hCard, _, hRetain⟩ := trim_for_second_extraction E A B hn hδ hA hB hDensity
  have hSize : (c * (δ / 2)) * n ≤ (V.card : ℝ) := by
    calc
      (c * (δ / 2)) * n = c * (δ * n / 2) := by ring
      _ ≤ c * (highRight E A B (δ * n / 2)).card := mul_le_mul_of_nonneg_left hCard hc
      _ ≤ (V.card : ℝ) := hFraction
  convert hRetain (c * (δ / 2)) V hV hSize using 1
  ring

end OMA.Erdos101BipartiteTrim
