import Mathlib

/-!
# Small binary exponents for the Erdős 1052 fixed core
-/

namespace Erdos1052SmallBinary

open Finset
open scoped BigOperators

private lemma odd_prime_product {S : Finset ℕ}
    (hS : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5) :
    Odd (∏ p ∈ S, p) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert p S hp ih =>
    rw [prod_insert hp]
    have h := hS p (mem_insert_self p S)
    exact (h.1.odd_of_ne_two h.2.1).mul
      (ih fun q hq => hS q (mem_insert_of_mem hq))

private lemma simple_prime_ge_seven {p : ℕ}
    (h : p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5) : 7 ≤ p := by
  obtain ⟨hp, h2, h3, h5⟩ := h
  by_contra hn
  have hp7 : p < 7 := Nat.lt_of_not_ge hn
  interval_cases p <;> first | omega | norm_num at hp

private lemma two_dvd_one_add {n : ℕ} (h : Odd n) : 2 ∣ 1 + n := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k + 1, by omega⟩

private lemma binary_power_bound {a e k : ℕ} {S : Finset ℕ}
    (hS : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5)
    (hbalance : (1 + 2 ^ a) * 10 * (1 + 5 ^ e) * (∏ p ∈ S, (1 + p)) =
      2 * (2 ^ a * 3 ^ 2 * 5 ^ e * (∏ p ∈ S, p)))
    (hleft : (2 : ℕ) ^ k ∣ (1 + 2 ^ a) * 10 * (1 + 5 ^ e) * (∏ p ∈ S, (1 + p))) :
    k ≤ a + 1 := by
  have h5 : Odd ((5 : ℕ) ^ e) := (by decide : Odd (5 : ℕ)).pow
  let oddPart : ℕ := 3 ^ 2 * 5 ^ e * (∏ p ∈ S, p)
  have hodd : Odd oddPart :=
    ((by decide : Odd ((3 : ℕ) ^ 2)).mul h5).mul (odd_prime_product hS)
  have ho0 : oddPart ≠ 0 := by
    intro h
    exact Nat.not_odd_zero (h ▸ hodd)
  have htwo0 : (2 : ℕ) ^ (a + 1) ≠ 0 := by positivity
  have hrhs : 2 * (2 ^ a * 3 ^ 2 * 5 ^ e * (∏ p ∈ S, p)) =
      2 ^ (a + 1) * oddPart := by
    dsimp [oddPart]
    rw [pow_succ]
    ac_rfl
  rw [hbalance, hrhs] at hleft
  have hval := (Nat.prime_two.pow_dvd_iff_le_factorization
    (mul_ne_zero htwo0 ho0)).mp hleft
  rw [Nat.factorization_mul htwo0 ho0, Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd hodd.not_two_dvd_nat,
    Nat.prime_two.factorization_pow, Finsupp.single_eq_same] at hval
  omega

/-- The even factors from the two fixed odd prime powers and the simple primes bound their number. -/
theorem card_bound_of_balance {a e : ℕ} {S : Finset ℕ}
    (hS : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5)
    (hbalance : (1 + 2 ^ a) * 10 * (1 + 5 ^ e) * (∏ p ∈ S, (1 + p)) =
      2 * (2 ^ a * 3 ^ 2 * 5 ^ e * (∏ p ∈ S, p))) :
    S.card + 1 ≤ a := by
  have h5 : Odd ((5 : ℕ) ^ e) := (by decide : Odd (5 : ℕ)).pow
  have hsimple : (2 : ℕ) ^ S.card ∣ ∏ p ∈ S, (1 + p) := by
    simpa only [prod_const] using
      (prod_dvd_prod_of_dvd (s := S) (fun _ => (2 : ℕ)) (fun p => 1 + p)
        fun p hp => two_dvd_one_add ((hS p hp).1.odd_of_ne_two (hS p hp).2.1))
  have hten : 2 ∣ (1 + 2 ^ a) * 10 := ⟨(1 + 2 ^ a) * 5, by ring⟩
  have hleft : (2 : ℕ) ^ (2 + S.card) ∣
      (1 + 2 ^ a) * 10 * (1 + 5 ^ e) * (∏ p ∈ S, (1 + p)) := by
    simpa only [pow_add, pow_two] using
      mul_dvd_mul (mul_dvd_mul hten (two_dvd_one_add h5)) hsimple
  have h := binary_power_bound hS hbalance hleft
  omega

private lemma simple_product_bound {S : Finset ℕ}
    (hS : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5) :
    7 ^ S.card * (∏ p ∈ S, (1 + p)) ≤ 8 ^ S.card * (∏ p ∈ S, p) := by
  have h : (∏ p ∈ S, (7 : ℕ) * (1 + p)) ≤ ∏ p ∈ S, 8 * p := by
    apply Finset.prod_le_prod'
    intro p hp
    have hseven := simple_prime_ge_seven (hS p hp)
    omega
  rw [Finset.prod_mul_distrib (f := fun _ => (7 : ℕ)) (g := fun p => 1 + p),
    Finset.prod_mul_distrib (f := fun _ => (8 : ℕ)) (g := fun p => p),
    Finset.prod_const, Finset.prod_const] at h
  exact h

/-- The fixed-core balance has no solution when the binary exponent is 1, 2, or 3
and the exponent of 5 is at least 2. -/
theorem noSmallBinaryBalance {a e : ℕ} {S : Finset ℕ}
    (ha : 0 < a) (ha3 : a ≤ 3) (he : 2 ≤ e)
    (hS : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5)
    (hbalance : (1 + 2 ^ a) * 10 * (1 + 5 ^ e) * (∏ p ∈ S, (1 + p)) =
      2 * (2 ^ a * 3 ^ 2 * 5 ^ e * (∏ p ∈ S, p))) : False := by
  have hcard := card_bound_of_balance hS hbalance
  let m := S.card
  let X : ℕ := 5 ^ e
  let P : ℕ := ∏ p ∈ S, p
  let Q : ℕ := ∏ p ∈ S, (1 + p)
  change (1 + 2 ^ a) * 10 * (1 + X) * Q = 2 * (2 ^ a * 3 ^ 2 * X * P) at hbalance
  have hm : m + 1 ≤ a := hcard
  have hq : 7 ^ m * Q ≤ 8 ^ m * P := simple_product_bound hS
  have h25 : 25 ≤ X := by
    simpa [X] using Nat.pow_le_pow_right (by decide : 0 < (5 : ℕ)) he
  have hx : 25 * (1 + X) ≤ 26 * X := by omega
  have hpos : 0 < X * P := by
    refine Nat.mul_pos (by omega) (Finset.prod_pos fun p hp => ?_)
    exact (hS p hp).1.pos
  have hconstant : (1 + 2 ^ a) * 10 * (26 * 8 ^ m) <
      (2 * (2 ^ a * 3 ^ 2)) * (25 * 7 ^ m) := by
    have hm2 : m ≤ 2 := by omega
    interval_cases a <;> interval_cases m <;> first | decide | omega
  have hstrict : 25 * 7 ^ m * ((1 + 2 ^ a) * 10 * (1 + X) * Q) <
      25 * 7 ^ m * (2 * (2 ^ a * 3 ^ 2 * X * P)) := by
    calc
      _ = ((1 + 2 ^ a) * 10) * (25 * (1 + X)) * (7 ^ m * Q) := by ring
      _ ≤ ((1 + 2 ^ a) * 10) * (26 * X) * (8 ^ m * P) := by gcongr
      _ = ((1 + 2 ^ a) * 10 * (26 * 8 ^ m)) * (X * P) := by ring
      _ < ((2 * (2 ^ a * 3 ^ 2)) * (25 * 7 ^ m)) * (X * P) :=
        Nat.mul_lt_mul_of_pos_right hconstant hpos
      _ = _ := by ring
  rw [hbalance] at hstrict
  exact (lt_irrefl _ hstrict)

private lemma simple_valuation {a e p : ℕ} {S : Finset ℕ}
    (hS : ∀ q ∈ S, q.Prime ∧ q ≠ 2 ∧ q ≠ 3 ∧ q ≠ 5)
    (hp2 : p ≠ 2) (hp3 : p ≠ 3) (hp5 : p ≠ 5) :
    (2 * (2 ^ a * 3 ^ 2 * 5 ^ e * (∏ q ∈ S, q))).factorization p =
      if p ∈ S then 1 else 0 := by
  have hP : (∏ q ∈ S, q) ≠ 0 := prod_ne_zero_iff.mpr fun q hq => (hS q hq).1.ne_zero
  have h2a : (2 : ℕ) ^ a ≠ 0 := by positivity
  have h32 : (3 : ℕ) ^ 2 ≠ 0 := by decide
  have h5e : (5 : ℕ) ^ e ≠ 0 := by positivity
  have h3 : (3 : ℕ).Prime := by decide
  have h5 : (5 : ℕ).Prime := by decide
  have hprod : (∏ q ∈ S, q).factorization p = if p ∈ S then 1 else 0 := by
    rw [Nat.factorization_prod_apply fun q hq => (hS q hq).1.ne_zero]
    have zero_other (q : ℕ) (hq : q ∈ S) (hne : q ≠ p) : q.factorization p = 0 := by
      simp [(hS q hq).1.factorization, hne]
    by_cases hp : p ∈ S
    · rw [if_pos hp, sum_eq_single p (fun q hq hne => zero_other q hq hne)]
      · exact (hS p hp).1.factorization_self
      · exact fun hc => (hc hp).elim
    · rw [if_neg hp]
      exact sum_eq_zero fun q hq => zero_other q hq fun h => hp (h ▸ hq)
  simp only [Nat.factorization_mul (by decide : (2 : ℕ) ≠ 0)
      (mul_ne_zero (mul_ne_zero (mul_ne_zero h2a h32) h5e) hP),
    Nat.factorization_mul (mul_ne_zero (mul_ne_zero h2a h32) h5e) hP,
    Nat.factorization_mul (mul_ne_zero h2a h32) h5e, Nat.factorization_mul h2a h32,
    Finsupp.add_apply, Nat.prime_two.factorization, Nat.prime_two.factorization_pow,
    h3.factorization_pow, h5.factorization_pow, Finsupp.single_apply, eq_comm, hp2, hp3, hp5,
    if_false, zero_add, hprod]

private lemma simple_mem_of_left_dvd {a p : ℕ} {S : Finset ℕ}
    (hS : ∀ q ∈ S, q.Prime ∧ q ≠ 2 ∧ q ≠ 3 ∧ q ≠ 5)
    (hp : p.Prime ∧ p ≠ 2 ∧ p ≠ 3 ∧ p ≠ 5)
    (hbalance : (1 + 2 ^ a) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q)) =
      2 * (2 ^ a * 3 ^ 2 * 5 ^ 2 * (∏ q ∈ S, q)))
    (hd : p ∣ (1 + 2 ^ a) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q))) : p ∈ S := by
  have hP : (∏ q ∈ S, q) ≠ 0 := prod_ne_zero_iff.mpr fun q hq => (hS q hq).1.ne_zero
  have hn : (2 * (2 ^ a * 3 ^ 2 * 5 ^ 2 * (∏ q ∈ S, q))) ≠ 0 := by positivity
  rw [hbalance] at hd
  have h := (hp.1.dvd_iff_one_le_factorization hn).mp hd
  rw [simple_valuation hS hp.2.1 hp.2.2.1 hp.2.2.2] at h
  by_contra hmem
  simp [hmem] at h

/-- The core factor 26 forces 13, and the unitary contribution of 13 forces 7. -/
theorem thirteen_and_seven_mem_of_e_two {a : ℕ} {S : Finset ℕ}
    (hS : ∀ q ∈ S, q.Prime ∧ q ≠ 2 ∧ q ≠ 3 ∧ q ≠ 5)
    (hbalance : (1 + 2 ^ a) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q)) =
      2 * (2 ^ a * 3 ^ 2 * 5 ^ 2 * (∏ q ∈ S, q))) : 13 ∈ S ∧ 7 ∈ S := by
  have h13d : 13 ∣ (1 + 2 ^ a) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q)) :=
    dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (by decide : 13 ∣ 1 + 5 ^ 2) _) _
  have h13 : 13 ∈ S := simple_mem_of_left_dvd hS (by decide) hbalance h13d
  have h14 : 14 ∣ ∏ q ∈ S, (1 + q) := Finset.dvd_prod_of_mem (fun q => 1 + q) h13
  have h7d : 7 ∣ (1 + 2 ^ a) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q)) :=
    dvd_mul_of_dvd_right ((by decide : 7 ∣ 14).trans h14) _
  exact ⟨h13, simple_mem_of_left_dvd hS (by decide) hbalance h7d⟩

private lemma simplified_e_two_balance {a : ℕ} {S : Finset ℕ}
    (hbalance : (1 + 2 ^ a) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q)) =
      2 * (2 ^ a * 3 ^ 2 * 5 ^ 2 * (∏ q ∈ S, q)))
    (h13 : 13 ∈ S) (h7 : 7 ∈ S) :
    32 * (1 + 2 ^ a) * (∏ q ∈ (S.erase 7).erase 13, (1 + q)) =
      45 * 2 ^ a * (∏ q ∈ (S.erase 7).erase 13, q) := by
  have h13' : 13 ∈ S.erase 7 := mem_erase.mpr ⟨by decide, h13⟩
  have hQ : (∏ q ∈ S, (1 + q)) =
      8 * (14 * ∏ q ∈ (S.erase 7).erase 13, (1 + q)) := by
    rw [← Finset.mul_prod_erase S (fun q => 1 + q) h7,
      ← Finset.mul_prod_erase (S.erase 7) (fun q => 1 + q) h13']
  have hP : (∏ q ∈ S, q) = 7 * (13 * ∏ q ∈ (S.erase 7).erase 13, q) := by
    rw [← Finset.mul_prod_erase S (fun q => q) h7,
      ← Finset.mul_prod_erase (S.erase 7) (fun q => q) h13']
  rw [hQ, hP] at hbalance
  nlinarith only [hbalance]

/-- Direct seed and binary tests exclude exponent of 5 equal to two through binary exponent six. -/
theorem noTwoExponentThroughSix {a : ℕ} {S : Finset ℕ} (ha6 : a ≤ 6)
    (hS : ∀ q ∈ S, q.Prime ∧ q ≠ 2 ∧ q ≠ 3 ∧ q ≠ 5)
    (hbalance : (1 + 2 ^ a) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q)) =
      2 * (2 ^ a * 3 ^ 2 * 5 ^ 2 * (∏ q ∈ S, q))) : False := by
  obtain ⟨h13, h7⟩ := thirteen_and_seven_mem_of_e_two hS hbalance
  let T := (S.erase 7).erase 13
  have hTsub : T ⊆ S := (erase_subset 13 (S.erase 7)).trans (erase_subset 7 S)
  have hT : ∀ q ∈ T, q.Prime ∧ q ≠ 2 ∧ q ≠ 3 ∧ q ≠ 5 := fun q hq => hS q (hTsub hq)
  have hexact : 32 * (1 + 2 ^ a) * (∏ q ∈ T, (1 + q)) =
      45 * 2 ^ a * (∏ q ∈ T, q) := simplified_e_two_balance hbalance h13 h7
  have hlhs : (2 : ℕ) ^ (5 + T.card) ∣ 32 * (1 + 2 ^ a) * (∏ q ∈ T, (1 + q)) := by
    have hprod : (2 : ℕ) ^ T.card ∣ ∏ q ∈ T, (1 + q) := by
      simpa only [prod_const] using
        (prod_dvd_prod_of_dvd (s := T) (fun _ => (2 : ℕ)) (fun q => 1 + q)
          fun q hq => two_dvd_one_add ((hT q hq).1.odd_of_ne_two (hT q hq).2.1))
    rw [pow_add]
    exact mul_dvd_mul (dvd_mul_right 32 _) hprod
  have hodd : Odd (45 * (∏ q ∈ T, q)) :=
    (by decide : Odd (45 : ℕ)).mul (odd_prime_product hT)
  have hodd0 : 45 * (∏ q ∈ T, q) ≠ 0 := fun h => Nat.not_odd_zero (h ▸ hodd)
  have hp2 : (2 : ℕ) ^ a ≠ 0 := by positivity
  have hreorder : 45 * 2 ^ a * (∏ q ∈ T, q) = 2 ^ a * (45 * (∏ q ∈ T, q)) := by ring
  rw [hexact, hreorder] at hlhs
  have hval := (Nat.prime_two.pow_dvd_iff_le_factorization (mul_ne_zero hp2 hodd0)).mp hlhs
  rw [Nat.factorization_mul hp2 hodd0, Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd hodd.not_two_dvd_nat,
    Nat.prime_two.factorization_pow, Finsupp.single_eq_same, add_zero] at hval
  have ha5 : 5 ≤ a := by omega
  interval_cases a
  · have hT0 : T.card = 0 := by omega
    rw [card_eq_zero.mp hT0] at hexact
    norm_num at hexact
  · have hd : (13 : ℕ) ^ 2 ∣
        (1 + (2 : ℕ) ^ 6) * 10 * (1 + 5 ^ 2) * (∏ q ∈ S, (1 + q)) :=
      dvd_mul_of_dvd_left (by decide : (13 : ℕ) ^ 2 ∣ (1 + 2 ^ 6) * 10 * (1 + 5 ^ 2)) _
    rw [hbalance] at hd
    have hn : (2 * ((2 : ℕ) ^ 6 * 3 ^ 2 * 5 ^ 2 * (∏ q ∈ S, q))) ≠ 0 := by
      have hP : (∏ q ∈ S, q) ≠ 0 := prod_ne_zero_iff.mpr fun q hq => (hS q hq).1.ne_zero
      positivity
    have h := ((by decide : (13 : ℕ).Prime).pow_dvd_iff_le_factorization hn).mp hd
    rw [simple_valuation hS (by decide : (13 : ℕ) ≠ 2) (by decide) (by decide), if_pos h13] at h
    omega

#print axioms card_bound_of_balance
#print axioms noSmallBinaryBalance
#print axioms thirteen_and_seven_mem_of_e_two
#print axioms noTwoExponentThroughSix

end Erdos1052SmallBinary
