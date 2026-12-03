import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.NumberTheory.Divisors
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import FormalConjectures.ErdosProblems.«1052»

/-!
# The unitary-divisor balance for the Erdős 1052 fixed core
-/

namespace Erdos1052FixedCore

open Finset
open scoped BigOperators

/-- Unitary divisors, including the number itself. -/
def unitaryDivisors (n : ℕ) : Finset ℕ :=
  {d ∈ n.divisors | d.Coprime (n / d)}

private lemma at_primeFactors {n d : ℕ} (hd : d ∣ n)
    (hcop : d.Coprime (n / d)) {p : ℕ} (hp : p ∈ d.primeFactors) :
    n.factorization p = d.factorization p := by
  rw [← Nat.div_mul_cancel hd, Nat.factorization_mul_apply_of_coprime hcop.symm]
  rw [Nat.factorization_eq_zero_of_not_dvd, zero_add]
  exact fun h => (Nat.prime_of_mem_primeFactors hp).ne_one
    (Nat.eq_one_of_dvd_coprimes hcop (Nat.dvd_of_mem_primeFactors hp) h)

private lemma unitary_divisor_product {n d : ℕ} (hn : n ≠ 0)
    (hd : d ∈ unitaryDivisors n) :
    d = ∏ p ∈ d.primeFactors, p ^ n.factorization p := by
  obtain ⟨hd, hcop⟩ := mem_filter.mp hd
  obtain ⟨hdvd, _⟩ := Nat.mem_divisors.mp hd
  have hd0 : d ≠ 0 := by
    rintro rfl
    exact hn (zero_dvd_iff.mp hdvd)
  calc d = ∏ p ∈ d.primeFactors, p ^ d.factorization p :=
        (Nat.prod_factorization_pow_eq_self hd0).symm
    _ = _ := prod_congr rfl fun _ hp => by rw [at_primeFactors hdvd hcop hp]

private lemma subset_realized {n : ℕ} (hn : n ≠ 0) {t : Finset ℕ}
    (ht : t ⊆ n.primeFactors) :
    ∃ d ∈ unitaryDivisors n, d.primeFactors = t := by
  let f := n.factorization.filter (· ∈ t)
  let d := f.prod (· ^ ·)
  have hle : f ≤ n.factorization := by
    intro p
    by_cases hp : p ∈ t <;> simp [f, hp]
  have hdf : d.factorization = f := Nat.factorization_prod_pow_eq_self_of_le_factorization hle
  have hdt : d.primeFactors = t := by
    rw [← Nat.support_factorization, hdf]
    ext p
    rw [Finsupp.mem_support_iff]
    change (n.factorization.filter (· ∈ t)) p ≠ 0 ↔ p ∈ t
    rw [Finsupp.filter_apply]
    by_cases hp : p ∈ t
    · have hp' : p ∈ (n.factorization).support := by simpa only [Nat.support_factorization] using ht hp
      rw [if_pos hp]
      exact ⟨fun _ => hp, fun _ => Finsupp.mem_support_iff.mp hp'⟩
    · simp [hp]
  have hdvd : d ∣ n := Nat.prod_pow_dvd_of_le_factorization hle
  have hpos : 0 < d := Nat.pos_of_ne_zero fun h => hn (zero_dvd_iff.mp (h ▸ hdvd))
  have hcop : d.Coprime (n / d) := by
    apply Nat.coprime_of_dvd
    intro p hp hpd hpn
    have hpt : p ∈ t := hdt ▸ Nat.mem_primeFactors.mpr ⟨hp, hpd, hpos.ne'⟩
    have hval : d.factorization p = n.factorization p := by simp [hdf, f, hpt]
    have hprod : n / d * d = n := Nat.div_mul_cancel hdvd
    have hdq : n / d ≠ 0 := by
      intro h
      exact hn (by simpa [h] using hprod.symm)
    have hsum : n.factorization p =
        (n / d).factorization p + d.factorization p := by
      simpa only [hprod, Finsupp.add_apply] using
        congrArg (fun f : ℕ →₀ ℕ => f p) (Nat.factorization_mul hdq hpos.ne')
    have hq := (hp.dvd_iff_one_le_factorization hdq).mp hpn
    omega
  exact ⟨d, mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨hdvd, hn⟩, hcop⟩, hdt⟩

/-- The sum of the unitary divisors factors over the prime-power components. -/
theorem sum_unitaryDivisors_eq_product {n : ℕ} (hn : n ≠ 0) :
    ∑ d ∈ unitaryDivisors n, d = ∏ p ∈ n.primeFactors, (1 + p ^ n.factorization p) := by
  rw [Finset.prod_one_add]
  refine Finset.sum_bij (fun d _ => d.primeFactors) ?_ ?_ ?_ ?_
  · intro d hd
    apply mem_powerset.mpr
    intro p hp
    have hdvd := (Nat.mem_divisors.mp (mem_filter.mp hd).1).1
    exact Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors hp,
      (Nat.dvd_of_mem_primeFactors hp).trans hdvd, hn⟩
  · intro d hd d' hd' he
    rw [unitary_divisor_product hn hd, unitary_divisor_product hn hd', he]
  · intro t ht
    obtain ⟨d, hd, hdt⟩ := subset_realized hn (mem_powerset.mp ht)
    exact ⟨d, hd, hdt⟩
  · exact fun _ hd => unitary_divisor_product hn hd

/-- The multiplicative unitary-divisor equation follows from the original problem's definition. -/
theorem unitary_balance {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) :
    (∏ p ∈ n.primeFactors, (1 + p ^ n.factorization p)) = 2 * n := by
  obtain ⟨hsum, hn⟩ := hn
  rw [← sum_unitaryDivisors_eq_product hn.ne']
  have hall : unitaryDivisors n = insert n (Erdos1052.properUnitaryDivisors n) := by
    ext d
    simp only [unitaryDivisors, mem_filter, Nat.mem_divisors, Erdos1052.properUnitaryDivisors,
      mem_Ico, mem_insert]
    constructor
    · rintro ⟨⟨hd, _⟩, hc⟩
      have hdn := Nat.le_of_dvd hn hd
      by_cases he : d = n
      · exact Or.inl he
      · exact Or.inr ⟨⟨Nat.pos_of_ne_zero (fun h => hn.ne' (zero_dvd_iff.mp (h ▸ hd))),
          lt_of_le_of_ne hdn he⟩, hd, hc⟩
    · rintro (rfl | ⟨_, hd, hc⟩)
      · simp [hn.ne', Nat.div_self hn]
      · exact ⟨⟨hd, hn.ne'⟩, hc⟩
  have hn' : n ∉ Erdos1052.properUnitaryDivisors n := by
    simp [Erdos1052.properUnitaryDivisors]
  rw [hall, sum_insert hn', hsum]
  omega

end Erdos1052FixedCore
