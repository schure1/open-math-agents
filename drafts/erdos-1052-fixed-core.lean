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

/-- A prime eligible to appear to the first power beside the core. -/
def SimplePrime (p : ℕ) : Prop := p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5

/-- The number obtained by adjoining the binary and simple primes to the core. -/
def completion (a e : ℕ) (S : Finset ℕ) : ℕ :=
  2 ^ a * 3 ^ 2 * 5 ^ e * ∏ p ∈ S, p

private lemma factorization_simple_product {S : Finset ℕ}
    (hS : ∀ q ∈ S, SimplePrime q) (p : ℕ) :
    (∏ q ∈ S, q).factorization p = if p ∈ S then 1 else 0 := by
  rw [Nat.factorization_prod_apply fun q hq => (hS q hq).1.ne_zero]
  have zero_other (q : ℕ) (hq : q ∈ S) (hne : q ≠ p) : q.factorization p = 0 := by
    simp [(hS q hq).1.factorization, hne]
  by_cases hp : p ∈ S
  · rw [if_pos hp, sum_eq_single p (fun q hq hne => zero_other q hq hne)]
    · exact (hS p hp).1.factorization_self
    · exact fun hc => (hc hp).elim
  · rw [if_neg hp]
    exact sum_eq_zero fun q hq => zero_other q hq fun h => hp (h ▸ hq)

theorem factorization_completion {a e : ℕ} {S : Finset ℕ}
    (hS : ∀ q ∈ S, SimplePrime q) (p : ℕ) :
    (completion a e S).factorization p =
      (if p = 2 then a else 0) + (if p = 3 then 2 else 0) +
      (if p = 5 then e else 0) + (if p ∈ S then 1 else 0) := by
  have hS0 : (∏ q ∈ S, q) ≠ 0 := prod_ne_zero_iff.mpr fun q hq => (hS q hq).1.ne_zero
  have ha : 2 ^ a ≠ 0 := pow_ne_zero _ (by decide)
  have hthree : (3 : ℕ) ^ 2 ≠ 0 := by decide
  have he : 5 ^ e ≠ 0 := pow_ne_zero _ (by decide)
  have h3 : (3 : ℕ).Prime := by decide
  have h5 : (5 : ℕ).Prime := by decide
  simp only [completion, Nat.factorization_mul (mul_ne_zero (mul_ne_zero ha hthree) he) hS0,
    Nat.factorization_mul (mul_ne_zero ha hthree) he, Nat.factorization_mul ha hthree,
    Finsupp.add_apply, Nat.prime_two.factorization_pow, h3.factorization_pow,
    h5.factorization_pow, factorization_simple_product hS, Finsupp.single_apply, eq_comm]

private lemma core_not_mem {S : Finset ℕ} (hS : ∀ q ∈ S, SimplePrime q) :
    2 ∉ S ∧ 3 ∉ S ∧ 5 ∉ S :=
  ⟨fun h => (hS 2 h).2.1 rfl, fun h => (hS 3 h).2.2.1 rfl, fun h => (hS 5 h).2.2.2 rfl⟩

/-- The balance equation for the exact core, with no assumptions on completion primes beyond
primality and exclusion of (2,3,5). -/
theorem completion_balance {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) :
    (1 + 2 ^ a) * 10 * (1 + 5 ^ e) * (∏ p ∈ S, (1 + p)) =
      2 * completion a e S := by
  obtain ⟨hn2, hn3, hn5⟩ := core_not_mem hS
  have hf2 : (completion a e S).factorization 2 = a := by
    simpa [hn2] using factorization_completion (a := a) (e := e) hS 2
  have hf3 : (completion a e S).factorization 3 = 2 := by
    simpa [hn3] using factorization_completion (a := a) (e := e) hS 3
  have hf5 : (completion a e S).factorization 5 = e := by
    simpa [hn5] using factorization_completion (a := a) (e := e) hS 5
  have hfS (p : ℕ) (hp : p ∈ S) : (completion a e S).factorization p = 1 := by
    obtain ⟨_, hp2, hp3, hp5⟩ := hS p hp
    simpa [hp2, hp3, hp5, hp] using factorization_completion (a := a) (e := e) hS p
  have hset : (completion a e S).primeFactors = insert 2 (insert 3 (insert 5 S)) := by
    ext p
    rw [← Nat.support_factorization, Finsupp.mem_support_iff]
    rcases eq_or_ne p 2 with rfl | hp2
    · simp [hf2, ha]
    rcases eq_or_ne p 3 with rfl | hp3
    · simp [hf3]
    rcases eq_or_ne p 5 with rfl | hp5
    · simp [hf5, he]
    · rw [factorization_completion hS p]
      by_cases hp : p ∈ S <;> simp [hp2, hp3, hp5, hp]
  have hprod : (∏ p ∈ S, (1 + p ^ (completion a e S).factorization p)) =
      ∏ p ∈ S, (1 + p) :=
    prod_congr rfl fun p hp => by simp [hfS p hp]
  have h := unitary_balance hperfect
  rw [hset, prod_insert, prod_insert, prod_insert hn5, hf2, hf3, hf5, hprod] at h
  · simpa [mul_assoc] using h
  · simp [hn3]
  · simp [hn2]

/-- The full valuation ledger, one identity for each prime. -/
theorem completion_valuation_balance {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (p : ℕ) :
    (1 + 2 ^ a).factorization p + (10 : ℕ).factorization p +
      (1 + 5 ^ e).factorization p + (∑ q ∈ S, (1 + q).factorization p) =
    (if p = 2 then 1 else 0) +
      ((if p = 2 then a else 0) + (if p = 3 then 2 else 0) +
        (if p = 5 then e else 0) + (if p ∈ S then 1 else 0)) := by
  have h := congrArg (fun n : ℕ => n.factorization p) (completion_balance ha he hS hperfect)
  have hprod : (∏ q ∈ S, (1 + q)) ≠ 0 := prod_ne_zero_iff.mpr fun q hq => by omega
  have hb : 1 + (2 : ℕ)^a ≠ 0 := by
    rw [Nat.add_comm]
    exact Nat.succ_ne_zero _
  have hten : (10 : ℕ) ≠ 0 := by decide
  have he' : 1 + (5 : ℕ)^e ≠ 0 := by
    rw [Nat.add_comm]
    exact Nat.succ_ne_zero _
  simpa only [Nat.factorization_mul (mul_ne_zero (mul_ne_zero hb hten) he') hprod,
    Nat.factorization_mul (mul_ne_zero hb hten) he',
    Nat.factorization_mul hb hten,
    Nat.factorization_mul (by decide : (2 : ℕ) ≠ 0) hperfect.2.ne', Finsupp.add_apply,
    Nat.factorization_prod_apply (fun q _ => by omega : ∀ q ∈ S, 1 + q ≠ 0),
    Nat.prime_two.factorization, Finsupp.single_apply, eq_comm, factorization_completion hS] using h

/-- The squarefree completion has at most one occurrence of a simple prime as a child. -/
theorem unique_parent {a e p q r : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hp : p ∈ S)
    (hq : q ∈ S) (hr : r ∈ S) (hpq : p ∣ 1 + q) (hpr : p ∣ 1 + r) : q = r := by
  by_contra hne
  have hval := completion_valuation_balance ha he hS hperfect p
  obtain ⟨hp', hp2, hp3, hp5⟩ := hS p hp
  simp only [hp2, hp3, hp5, hp, if_false, if_true, zero_add] at hval
  have hq' := (hp'.dvd_iff_one_le_factorization (by omega : 1 + q ≠ 0)).mp hpq
  have hr' := (hp'.dvd_iff_one_le_factorization (by omega : 1 + r ≠ 0)).mp hpr
  have hsum : (1 + q).factorization p + (1 + r).factorization p ≤
      ∑ x ∈ S, (1 + x).factorization p := by
    simpa [hne] using
      (Finset.sum_le_sum_of_subset (f := fun x => (1 + x).factorization p)
        (show {q, r} ⊆ S from insert_subset_iff.mpr ⟨hq, singleton_subset_iff.mpr hr⟩))
  omega

/-- The total charge at (3) available to simple-prime successors. -/
theorem three_budget {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) :
    (1 + 2 ^ a).factorization 3 + (1 + 5 ^ e).factorization 3 +
      (∑ p ∈ S, (1 + p).factorization 3) = 2 := by
  have h := completion_valuation_balance ha he hS hperfect 3
  have h10 : (10 : ℕ).factorization 3 = 0 :=
    Nat.factorization_eq_zero_of_not_dvd (by decide)
  simpa [h10, (core_not_mem hS).2.1] using h

private lemma three_dvd_of_exceptional {p : ℕ} (hp : p % 3 = 2) : 3 ∣ 1 + p := by
  rw [Nat.dvd_iff_mod_eq_zero]
  omega

/-- The number of exceptional simple primes fits the valuation ledger. -/
theorem exceptional_count {a e : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) :
    (1 + 2 ^ a).factorization 3 + (1 + 5 ^ e).factorization 3 +
      (S.filter fun p => p % 3 = 2).card ≤ 2 := by
  have hf : (S.filter fun p => p % 3 = 2).card ≤
      ∑ p ∈ S, (1 + p).factorization 3 := by
    calc
      _ = ∑ p ∈ S.filter (fun p => p % 3 = 2), 1 := by simp
      _ ≤ ∑ p ∈ S.filter (fun p => p % 3 = 2), (1 + p).factorization 3 := by
        apply sum_le_sum
        intro p hp
        exact ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization
          (by omega : 1 + p ≠ 0)).mp (three_dvd_of_exceptional (mem_filter.mp hp).2)
      _ ≤ _ := Finset.sum_le_sum_of_subset (filter_subset _ _)
  have h := three_budget ha he hS hperfect
  omega

private lemma simple_ne_even {p : ℕ} (hp : SimplePrime p) : p % 2 = 1 := by
  by_contra h
  have hdvd : 2 ∣ p := Nat.dvd_iff_mod_eq_zero.mpr (by omega)
  exact hp.2.1 ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hp.1).mp hdvd).symm

/-- Every possible parent is at least twice its child minus one. -/
theorem parent_growth {p q : ℕ} (hp : SimplePrime p) (hq : SimplePrime q)
    (hd : p ∣ 1 + q) : 2 * p ≤ 1 + q := by
  obtain ⟨k, hk⟩ := hd
  have hk2 : 2 ≤ k := by
    by_contra h
    have hvalues : k = 0 ∨ k = 1 := by omega
    rcases hvalues with rfl | rfl
    · simp at hk
    · have hpodd := simple_ne_even hp
      have hqodd := simple_ne_even hq
      simp only [mul_one] at hk
      omega
  rw [hk, mul_comm 2 p]
  exact Nat.mul_le_mul_left p hk2

/-- An ordinary parent of an exceptional prime is at least four times the child minus one. -/
theorem ordinary_parent_growth {p q : ℕ} (hp : SimplePrime p) (hq : SimplePrime q)
    (hpp : p % 3 = 2) (hqq : q % 3 = 1) (hd : p ∣ 1 + q) :
    4 * p ≤ 1 + q := by
  have htwo := parent_growth hp hq hd
  obtain ⟨k, hk⟩ := hd
  by_cases h : 4 ≤ k
  · rw [hk, mul_comm 4 p]
    exact Nat.mul_le_mul_left p h
  have hvals : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  have hp0 := hp.1.pos
  rcases hvals with rfl | rfl | rfl | rfl <;> omega

private lemma small_modulus_pow_one_add_dvd {b d e : ℕ} (hb : b ≡ 1 [MOD d]) :
    d ∣ 1 + b ^ e ↔ d ∣ 2 := by
  have hpower : 1 + b ^ e ≡ 2 [MOD d] := by
    simpa using (Nat.ModEq.refl 1).add (hb.pow e)
  change (1 + b ^ e) % d = 2 % d at hpower
  rw [Nat.dvd_iff_mod_eq_zero, Nat.dvd_iff_mod_eq_zero, hpower]

/-- An odd number of the fixed-core shape cannot be unitary perfect. -/
theorem no_perfect_completion_zero {e : ℕ} {S : Finset ℕ}
    (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q) :
    ¬ Erdos1052.IsUnitaryPerfect (completion 0 e S) := by
  intro h
  obtain ⟨hn2, hn3, hn5⟩ := core_not_mem hS
  let n := completion 0 e S
  have hf2 : n.factorization 2 = 0 := by
    simpa [n, hn2] using factorization_completion (a := 0) (e := e) hS 2
  have hf3 : n.factorization 3 = 2 := by
    simpa [n, hn3] using factorization_completion (a := 0) (e := e) hS 3
  have hf5 : n.factorization 5 = e := by
    simpa [n, hn5] using factorization_completion (a := 0) (e := e) hS 5
  have h3 : 3 ∈ n.primeFactors := by
    rw [← Nat.support_factorization, Finsupp.mem_support_iff, hf3]
    decide
  have h5 : 5 ∈ n.primeFactors.erase 3 := by
    refine mem_erase.mpr ⟨by decide, ?_⟩
    rwa [← Nat.support_factorization, Finsupp.mem_support_iff, hf5]
  have hdiv : 2 ∣ 1 + 5 ^ e :=
    (small_modulus_pow_one_add_dvd (e := e) (by decide : 5 ≡ 1 [MOD 2])).mpr (dvd_refl 2)
  have hsum := unitary_balance h
  change (∏ p ∈ n.primeFactors, (1 + p ^ n.factorization p)) = 2 * n at hsum
  rw [← mul_prod_erase _ _ h3, ← mul_prod_erase _ _ h5, hf3, hf5] at hsum
  have hfour : 2 ^ 2 ∣ 2 * n := by
    rw [← hsum, pow_two]
    exact mul_dvd_mul (by decide : 2 ∣ 1 + (3 : ℕ) ^ 2) (dvd_mul_of_dvd_left hdiv _)
  have hv := (Nat.prime_two.pow_dvd_iff_le_factorization
    (mul_ne_zero (by decide : (2 : ℕ) ≠ 0) h.2.ne')).mp hfour
  rw [Nat.factorization_mul (by decide : (2 : ℕ) ≠ 0) h.2.ne',
    Finsupp.add_apply, Nat.prime_two.factorization_self] at hv
  change 2 ≤ 1 + n.factorization 2 at hv
  rw [hf2] at hv
  omega

private theorem simple_prime_forced {a e p : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hp : SimplePrime p)
    (hpositive : 0 < (1 + 5 ^ e).factorization p +
      ∑ q ∈ S, (1 + q).factorization p) : p ∈ S := by
  by_contra hpS
  have h := completion_valuation_balance ha he hS hperfect p
  obtain ⟨_, hp2, hp3, hp5⟩ := hp
  simp only [hp2, hp3, hp5, hpS, if_false, zero_add] at h
  omega

private lemma component_forces_prime {a e p : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hp : SimplePrime p)
    (hd : p ∣ 1 + 5 ^ e) : p ∈ S := by
  have hne : 1 + (5 : ℕ)^e ≠ 0 := by rw [Nat.add_comm]; exact Nat.succ_ne_zero _
  have hv := (hp.1.dvd_iff_one_le_factorization hne).mp hd
  exact simple_prime_forced ha he hS hperfect hp (by omega)

/-- Every simple prime dividing a successor lies in the completion. -/
theorem successor_forces_prime {a e p q : ℕ} {S : Finset ℕ}
    (ha : a ≠ 0) (he : e ≠ 0) (hS : ∀ q ∈ S, SimplePrime q)
    (hperfect : Erdos1052.IsUnitaryPerfect (completion a e S)) (hp : SimplePrime p)
    (hq : q ∈ S) (hd : p ∣ 1 + q) : p ∈ S := by
  have hv := (hp.1.dvd_iff_one_le_factorization (by omega : 1 + q ≠ 0)).mp hd
  have hle : (1 + q).factorization p ≤ ∑ r ∈ S, (1 + r).factorization p := by
    exact Finset.single_le_sum (f := fun r => (1 + r).factorization p)
      (fun _ _ => Nat.zero_le _) hq
  exact simple_prime_forced ha he hS hperfect hp (by omega)

private lemma odd_multiple_source {k d p : ℕ} (hk : Odd k) (hp : p ∣ 1 + 5 ^ d) :
    p ∣ 1 + 5 ^ (d * k) := by
  rw [pow_mul]
  exact hp.trans (by simpa using hk.nat_add_dvd_pow_add_pow 1 (5^d))

/-- A core component divisible by twenty-seven already exhausts the valuation budget. -/
theorem no_perfect_completion_of_core_27 {a e : ℕ} {S : Finset ℕ}
    (he : e ≠ 0) (hdiv : 27 ∣ 1 + 5 ^ e) (hS : ∀ q ∈ S, SimplePrime q) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  by_cases ha : a = 0
  · subst a
    exact no_perfect_completion_zero he hS
  intro h
  have hne : 1 + (5 : ℕ)^e ≠ 0 := by rw [Nat.add_comm]; exact Nat.succ_ne_zero _
  have hcharge : 3 ≤ (1 + 5 ^ e).factorization 3 :=
    ((by decide : Nat.Prime 3).pow_dvd_iff_le_factorization hne).mp hdiv
  have hb := three_budget ha he hS h
  omega

/-- Every exponent congruent to nine modulo eighteen has the ternary obstruction. -/
theorem no_perfect_completion_e_mod_eighteen {a e : ℕ} {S : Finset ℕ}
    (he : e % 18 = 9) (hS : ∀ q ∈ S, SimplePrime q) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  have hk : Odd (2 * (e / 18) + 1) := ⟨e / 18, by omega⟩
  apply no_perfect_completion_of_core_27 (by omega) _ hS
  rw [show e = 9 * (2 * (e / 18) + 1) by omega]
  exact odd_multiple_source hk (by decide : 27 ∣ 1 + (5 : ℕ) ^ 9)

/-- The two forced primes over (5^8+1) overspend the ternary valuation. -/
theorem no_perfect_completion_e_mod_sixteen {a e : ℕ} {S : Finset ℕ}
    (he : e % 16 = 8) (hS : ∀ q ∈ S, SimplePrime q) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  have he0 : e ≠ 0 := by omega
  by_cases ha : a = 0
  · subst a
    exact no_perfect_completion_zero he0 hS
  intro h
  have heq : e = 8 * (2 * (e / 16) + 1) := by omega
  have hk : Odd (2 * (e / 16) + 1) := ⟨e / 16, by omega⟩
  have hp17 : SimplePrime 17 := by norm_num [SimplePrime]
  have hp11489 : SimplePrime 11489 := by norm_num [SimplePrime]
  have h17 : 17 ∈ S := component_forces_prime ha he0 hS h hp17
    (by rw [heq]; exact odd_multiple_source hk (by decide : 17 ∣ 1 + (5 : ℕ) ^ 8))
  have h11489 : 11489 ∈ S := component_forces_prime ha he0 hS h hp11489
    (by rw [heq]; exact odd_multiple_source hk (by decide : 11489 ∣ 1 + (5 : ℕ) ^ 8))
  have hcharge : 2 ≤ (1 + 17 : ℕ).factorization 3 :=
    ((by decide : Nat.Prime 3).pow_dvd_iff_le_factorization (by decide)).mp (by decide)
  have hcharge' : 1 ≤ (1 + 11489 : ℕ).factorization 3 :=
    ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization (by decide)).mp (by decide)
  have hsub : {17, 11489} ⊆ S :=
    insert_subset_iff.mpr ⟨h17, singleton_subset_iff.mpr h11489⟩
  have hsum : (1 + 17 : ℕ).factorization 3 + (1 + 11489 : ℕ).factorization 3 ≤
      ∑ q ∈ S, (1 + q).factorization 3 := by
    simpa only [sum_insert (by decide : (17 : ℕ) ∉ ({11489} : Finset ℕ)), sum_singleton] using
      (Finset.sum_le_sum_of_subset (f := fun q => (1 + q).factorization 3) hsub)
  have hbudget := three_budget ha he0 hS h
  omega

/-- A factor of (5^{32}+1) forces a successor divisible by (27). -/
theorem no_perfect_completion_e_mod_sixty_four {a e : ℕ} {S : Finset ℕ}
    (he : e % 64 = 32) (hS : ∀ q ∈ S, SimplePrime q) :
    ¬ Erdos1052.IsUnitaryPerfect (completion a e S) := by
  have he0 : e ≠ 0 := by omega
  by_cases ha : a = 0
  · subst a
    exact no_perfect_completion_zero he0 hS
  intro h
  have heq : e = 32 * (2 * (e / 64) + 1) := by omega
  have hk : Odd (2 * (e / 64) + 1) := ⟨e / 64, by omega⟩
  have h641 : 641 ∈ S := component_forces_prime ha he0 hS h (by norm_num [SimplePrime])
    (by rw [heq]; exact odd_multiple_source hk (by norm_num : 641 ∣ 1 + (5 : ℕ) ^ 32))
  have h107 : 107 ∈ S := successor_forces_prime ha he0 hS h (by norm_num [SimplePrime])
    h641 (by decide)
  have hcharge : 3 ≤ (1 + 107 : ℕ).factorization 3 :=
    ((by decide : Nat.Prime 3).pow_dvd_iff_le_factorization (by decide)).mp (by decide)
  have hsum : (1 + 107 : ℕ).factorization 3 ≤ ∑ q ∈ S, (1 + q).factorization 3 :=
    Finset.single_le_sum (f := fun q => (1 + q).factorization 3)
      (fun _ _ => Nat.zero_le _) h107
  have hbudget := three_budget ha he0 hS h
  omega

#print axioms unitary_balance
#print axioms completion_balance
#print axioms unique_parent
#print axioms three_budget
#print axioms exceptional_count
#print axioms no_perfect_completion_zero
#print axioms no_perfect_completion_e_mod_eighteen
#print axioms no_perfect_completion_e_mod_sixteen
#print axioms no_perfect_completion_e_mod_sixty_four

end Erdos1052FixedCore
