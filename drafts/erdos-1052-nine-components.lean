import «erdos-1052-fixed-core»
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # The arithmetic reduction for nine odd components of a unitary perfect number -/

namespace Erdos1052Nine

open Finset

def oddBases (n : ℕ) : Finset ℕ := n.primeFactors.erase 2

def component (n p : ℕ) : ℕ := p ^ n.factorization p

theorem oddBases_card_le_succ_binary {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) :
    (oddBases n).card ≤ n.factorization 2 + 1 := by
  have hsmall : 2 ^ (oddBases n).card ∣ ∏ p ∈ oddBases n, (1 + component n p) := by
    simpa using Finset.prod_dvd_prod_of_dvd (s := oddBases n) (fun _ => 2)
      (fun p => 1 + component n p) (fun p hp => by
        obtain ⟨hne,hp⟩ := Finset.mem_erase.mp hp
        have ho := ((Nat.prime_of_mem_primeFactors hp).odd_of_ne_two hne).pow
          (n := n.factorization p)
        simpa [component, add_comm] using ho.add_one.two_dvd)
  have hdiv : 2 ^ (oddBases n).card ∣ 2*n :=
    (Erdos1052FixedCore.unitary_balance hn) ▸ hsmall.trans
      (Finset.prod_dvd_prod_of_subset _ _ _ (Finset.erase_subset 2 n.primeFactors))
  have h0 : n ≠ 0 := hn.2.ne'
  have h := (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.mul_ne_zero (by decide) h0)).mp hdiv
  simpa [Nat.factorization_mul (by decide : 2 ≠ 0) h0, Nat.Prime.factorization_self,
    Nat.prime_two, add_comm] using h

theorem actual_balance_of_two {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hcard : 2 ≤ (oddBases n).card) :
    n = 2 ^ n.factorization 2 * ∏ p ∈ oddBases n, component n p ∧
    (2 ^ n.factorization 2 + 1) * (∏ p ∈ oddBases n, (1 + component n p)) =
        2 ^ (n.factorization 2 + 1) * ∏ p ∈ oddBases n, component n p := by
  have ha := oddBases_card_le_succ_binary hn
  have h2 : 2 ∈ n.primeFactors := by
    rw [← Nat.support_factorization, Finsupp.mem_support_iff]
    omega
  have hprod := (Finset.mul_prod_erase n.primeFactors (component n) h2).trans
    (Nat.prod_factorization_pow_eq_self hn.2.ne')
  have hsig := (Finset.mul_prod_erase n.primeFactors (fun p => 1 + component n p) h2).trans
    (Erdos1052FixedCore.unitary_balance hn)
  refine ⟨hprod.symm,?_⟩
  change (component n 2 + 1) * _ = _
  rw [Nat.add_comm (component n 2) 1]
  calc _ = 2*n := hsig
       _ = _ := by conv_lhs => rw [← hprod]
                   simp only [component, oddBases, pow_succ]
                   ac_rfl

theorem actual_balance {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hcard : (oddBases n).card = 9) :
    n = 2 ^ n.factorization 2 * ∏ p ∈ oddBases n, component n p ∧
    (2 ^ n.factorization 2 + 1) * (∏ p ∈ oddBases n, (1 + component n p)) =
        2 ^ (n.factorization 2 + 1) * ∏ p ∈ oddBases n, component n p :=
  actual_balance_of_two hn (by omega)

theorem seed_dvd_odd_product {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hcard : (oddBases n).card = 9) :
    2 ^ n.factorization 2 + 1 ∣ ∏ p ∈ oddBases n, component n p := by
  obtain ⟨_,hbal⟩ := actual_balance hn hcard
  have hpos := oddBases_card_le_succ_binary hn
  have ha : 0 < n.factorization 2 := by omega
  have ht : Odd (2 ^ n.factorization 2 + 1) := by
    obtain ⟨a,ha⟩ := Nat.exists_eq_succ_of_ne_zero ha.ne'
    rw [ha, pow_succ]
    exact ⟨2^a, by omega⟩
  have hc := ((Nat.coprime_two_left.mpr ht).symm).pow_right (n.factorization 2 + 1)
  exact hc.dvd_of_dvd_mul_left (hbal ▸ dvd_mul_right _ _)

set_option exponentiation.threshold 1024 in
theorem binary_range_of_size_bound {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hcard : (oddBases n).card = 9) (hsize : n < 2^1024) :
    8 ≤ n.factorization 2 ∧ n.factorization 2 ≤ 511 := by
  obtain ⟨hprod,_⟩ := actual_balance hn hcard
  have hpos : 0 < ∏ p ∈ oddBases n, component n p :=
    Finset.prod_pos fun p hp => pow_pos
      (Nat.prime_of_mem_primeFactors (Finset.mem_erase.mp hp).2).pos _
  have hseed := Nat.le_of_dvd hpos (seed_dvd_odd_product hn hcard)
  have hpow : 2^(n.factorization 2 + n.factorization 2) < 2^1024 := by
    apply lt_trans _ hsize
    calc _ = 2^(n.factorization 2) * 2^(n.factorization 2) := pow_add ..
         _ < 2^(n.factorization 2) * ∏ p ∈ oddBases n, component n p :=
             Nat.mul_lt_mul_of_pos_left (by omega) (pow_pos (by decide) _)
         _ = n := hprod.symm
  have hlt : n.factorization 2 + n.factorization 2 < 1024 :=
    (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp hpow
  have := oddBases_card_le_succ_binary hn
  omega

end Erdos1052Nine
