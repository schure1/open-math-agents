import «erdos-1052-nine-components»
import Mathlib.Tactic.Linarith

/-! Exact cross-multiplication for componentwise lower bounds in a unitary balance. -/

namespace Erdos1052Nine

/-- Replacing a component by a smaller positive integer increases its abundancy.
The lower bounds may coincide, even when their actual primaries are distinct. -/
theorem prefix_minima {ι : Type*} (s : Finset ι) {x w : ι → ℕ} {A B : ℕ}
    (hx : ∀ i ∈ s, 0 < x i) (hw : ∀ i ∈ s, w i ≤ x i)
    (hbal : A * (∏ i ∈ s, (x i + 1)) = B * ∏ i ∈ s, x i) :
    B * (∏ i ∈ s, w i) ≤ A * ∏ i ∈ s, (w i + 1) := by
  have hprod : (∏ i ∈ s, ((x i + 1) * w i)) ≤ ∏ i ∈ s, ((w i + 1) * x i) :=
    Finset.prod_le_prod' (fun i hi => by have := hw i hi; nlinarith)
  simp only [Finset.prod_mul_distrib] at hprod
  have hm := Nat.mul_le_mul_left A hprod
  rw [← Nat.mul_assoc, hbal] at hm
  have hh : (B * (∏ i ∈ s, w i)) * (∏ i ∈ s, x i) ≤
      (A * (∏ i ∈ s, (w i + 1))) * (∏ i ∈ s, x i) := by
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hm
  exact Nat.le_of_mul_le_mul_right hh (Finset.prod_pos hx)

/-- A certificate assigning lower bounds to the actual odd components can close
the entire binary-exponent slice in one inequality. -/
theorem actual_minima {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hcard : (oddBases n).card = 9) (w : ℕ → ℕ)
    (hw : ∀ p ∈ oddBases n, w p ≤ component n p) :
    2 ^ (n.factorization 2 + 1) * (∏ p ∈ oddBases n, w p) ≤
    (2 ^ n.factorization 2 + 1) * ∏ p ∈ oddBases n, (w p + 1) := by
  obtain ⟨_, h⟩ := actual_balance hn hcard
  apply prefix_minima _ (x := component n) _ hw
  · simpa only [Nat.add_comm] using h
  · intro p hp
    exact pow_pos (Nat.prime_of_mem_primeFactors (Finset.mem_erase.mp hp).2).pos _

/-- Remove one selected primary and reduce its ratio by a checked common
factor. The certificate only needs to exhibit the two exact multiplications. -/
theorem cancel_prefix {A B A' B' g x U V : ℕ} (hg : 0 < g)
    (ha : g * A' = A * (x+1)) (hb : g * B' = B * x)
    (h : A * (x+1) * U = B * x * V) : A' * U = B' * V := by
  apply Nat.eq_of_mul_eq_mul_left hg
  simpa only [← Nat.mul_assoc, ha, hb] using h

/-- The binary budget at a reduced prefix equals the total valuation still
required from the remaining odd components. -/
theorem prefix_binary_budget {ι : Type*} (s : Finset ι) {x : ι → ℕ} {A B : ℕ}
    (hA : Odd A) (hB : B ≠ 0) (hx : ∀ i ∈ s, Odd (x i))
    (hbal : A * (∏ i ∈ s, (x i + 1)) = B * ∏ i ∈ s, x i) :
    (∑ i ∈ s, (x i + 1).factorization 2) = B.factorization 2 := by
  have hA0 : A ≠ 0 := by obtain ⟨k,hk⟩ := hA; omega
  have hx0 : ∀ i ∈ s, x i ≠ 0 := by
    intro i hi
    obtain ⟨k,hk⟩ := hx i hi
    omega
  have hz : ∀ i ∈ s, (x i).factorization 2 = 0 :=
    fun i hi => Nat.factorization_eq_zero_of_not_dvd (hx i hi).not_two_dvd_nat
  have hh := congrArg (fun z : ℕ => z.factorization 2) hbal
  have hn₁ : (∏ i ∈ s, (x i + 1)) ≠ 0 := Finset.prod_ne_zero_iff.mpr (by simp)
  have hn₂ := Finset.prod_ne_zero_iff.mpr hx0
  simp only [Nat.factorization_mul hA0 hn₁, Nat.factorization_mul hB hn₂,
    Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hA.not_two_dvd_nat, zero_add,
    Nat.factorization_prod_apply (fun i (_ : i ∈ s) => Nat.succ_ne_zero (x i)),
    Nat.factorization_prod_apply hx0, Finset.sum_eq_zero hz, Nat.add_zero] at hh
  exact hh

/-- Any binary budget exceeding the charged caps and the combined free
allowance forces one free component to reach the displayed numeric threshold. -/
theorem free_binary_donor {ι : Type*} (free : Finset ι) {x : ι → ℕ} {b C j : ℕ}
    (hbudget : b ≤ C + ∑ i ∈ free, (x i + 1).factorization 2)
    (hgain : C + free.card * j < b) :
    ∃ i ∈ free, 2^(j+1) ≤ x i + 1 := by
  by_contra! h
  have hf : ∀ i ∈ free, (x i + 1).factorization 2 ≤ j := by
    intro i hi
    by_contra! hh
    have hd := (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.succ_ne_zero (x i))).mpr
      (show j+1 ≤ (x i + 1).factorization 2 by omega)
    exact (Nat.not_le_of_lt (h i hi)) (Nat.le_of_dvd (Nat.succ_pos _) hd)
  have hs := Finset.sum_le_sum hf
  simp at hs
  omega

/-- A fixed odd prime base can donate at most the binary valuation of its
successor, for every exponent. In fact primality of the base is unnecessary. -/
theorem power_binary_cap {q : ℕ} (hq : Odd q) (e : ℕ) :
    (q^e + 1).factorization 2 ≤ (q+1).factorization 2 := by
  obtain ⟨s, hs⟩ := hq
  have ho : Odd q := ⟨s, hs⟩
  have odd_case : ∀ k : ℕ, ∃ t : ℕ, q^(2*k+1)+1 = (q+1)*t ∧ Odd t := by
    intro k
    induction k with
    | zero => exact ⟨1, by simp, by decide⟩
    | succ k ih =>
      obtain ⟨t, ht, u, hu⟩ := ih
      refine ⟨t + q^(2*k+1)*(2*s), ?_, u+q^(2*k+1)*s, ?_⟩
      · rw [show 2*(k+1)+1 = (2*k+1)+2 by omega, pow_add]
        rw [Nat.mul_add, ← ht]
        rw [hs]
        ring
      · rw [hu]
        ring
  rcases Nat.even_or_odd e with ⟨k, hk⟩ | ⟨k, hk⟩
  · obtain ⟨z,hz⟩ := ho.pow (n := k)
    have he : q^e + 1 = 2*(2*(z^2+z)+1) := by
      rw [hk, pow_add, hz]
      ring
    rw [he, Nat.factorization_mul (by decide) (by positivity), Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd (Nat.not_two_dvd_bit1 _), add_zero]
    have hc := Nat.prime_two.dvd_iff_one_le_factorization (Nat.succ_ne_zero q)
    simpa only [Nat.Prime.factorization_self Nat.prime_two] using hc.mp ho.add_one.two_dvd
  · have he : e = 2*k+1 := by omega
    obtain ⟨t,ht,hot⟩ := odd_case k
    have ht0 : t ≠ 0 := by obtain ⟨u, hu⟩ := hot; omega
    rw [he, ht, Nat.factorization_mul (Nat.succ_ne_zero q) ht0, Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd hot.not_two_dvd_nat, add_zero]

/-- Product comparison for disjoint lists of charged and free factors. The
domains may be different, so that assigned powers can be indexed by their
certified bases, without computing an inverse from powers back to bases. -/
theorem grouped_prefix_minima {ι κ : Type*} (F : Finset ι) (R : Finset κ)
    (x w : ι → ℕ) (y z : κ → ℕ) {A B : ℕ}
    (hx : ∀ i ∈ F, 0 < x i) (hy : ∀ j ∈ R, 0 < y j)
    (hw : ∀ i ∈ F, w i ≤ x i) (hz : ∀ j ∈ R, z j ≤ y j)
    (h : A * ((∏ i ∈ F, (x i + 1)) * (∏ j ∈ R, (y j + 1))) =
      B * ((∏ i ∈ F, x i) * (∏ j ∈ R, y j))) :
    B * ((∏ i ∈ F, w i) * (∏ j ∈ R, z j)) ≤
    A * ((∏ i ∈ F, (w i+1)) * (∏ j ∈ R, (z j+1))) := by
  classical
  let S := F.disjSum R
  let actual := Sum.elim x y
  let minima := Sum.elim w z
  have hsx : ∀ i ∈ S, 0 < actual i := by
    rintro (i | i) hi
    · exact hx i (Finset.inl_mem_disjSum.mp hi)
    · exact hy i (Finset.inr_mem_disjSum.mp hi)
  have hsm : ∀ i ∈ S, minima i ≤ actual i := by
    rintro (i | i) hi
    · exact hw i (Finset.inl_mem_disjSum.mp hi)
    · exact hz i (Finset.inr_mem_disjSum.mp hi)
  have hh := prefix_minima S hsx hsm (A := A) (B := B)
  simpa [S, actual, minima, Finset.prod_disjSum] using
    (hh (by simpa [S, actual, Finset.prod_disjSum] using h))

/-- The numeric test for a charged-base/free-slot split, with one free donor.
Supply the donor's actual value and any proven lower bound D on it. Remaining
free factors all use the single lower bound X. -/
theorem charged_donor_cutoff {ι : Type*} (F : Finset ι) (U : Finset ℕ)
    (x w : ι → ℕ) {A B d D X : ℕ} (hd : d ∈ U)
    (hx : ∀ i ∈ F, 0 < x i) (hy : ∀ y ∈ U, 0 < y)
    (hw : ∀ i ∈ F, w i ≤ x i) (hX : ∀ y ∈ U, X ≤ y) (hD : D ≤ d)
    (h : A * ((∏ i ∈ F, (x i + 1)) * (∏ y ∈ U, (y + 1))) =
      B * ((∏ i ∈ F, x i) * U.prod id)) :
    B * ((∏ i ∈ F, w i) * (X^(U.card-1) * D)) ≤
    A * ((∏ i ∈ F, (w i + 1)) * ((X+1)^(U.card-1) * (D+1))) := by
  let z := fun y : ℕ => if y = d then D else X
  have hz : ∀ y ∈ U, z y ≤ y := by
    intro y hy
    by_cases he : y = d
    · simpa [z, he] using hD
    · simpa [z, he] using hX y hy
  have hh := grouped_prefix_minima F U x w id z hx hy hw hz h
  have zer : ∀ y ∈ U.erase d, z y = X :=
    fun y hy => if_neg (Finset.mem_erase.mp hy).1
  have zprod : U.prod z = X^(U.card-1) * D := by
    rw [← Finset.prod_erase_mul _ _ hd, Finset.prod_congr rfl zer]
    simp [z, Finset.card_erase_of_mem hd]
  have zplus : (∏ y ∈ U, (z y+1)) = (X+1)^(U.card-1) * (D+1) := by
    rw [← Finset.prod_erase_mul _ _ hd, Finset.prod_congr rfl (fun y hy => congrArg (·+1) (zer y hy))]
    simp [z, Finset.card_erase_of_mem hd]
  simpa only [zprod, zplus] using hh

end Erdos1052Nine
