import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Log
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # Sound reflection for the last two remaining unitary prime powers -/

namespace Erdos1052Nine

/-- The two-factor identity holds before any primality or coprimality test. -/
theorem pair_factor_identity (A B x y : ℤ)
    (h : A*(x+1)*(y+1) = B*x*y) :
    ((B-A)*x-A)*((B-A)*y-A) = A*B := by
  linear_combination (A-B)*h

theorem pair_numeric_bounds {A B x y : ℕ} (ha : 0 < A) (hd : A < B)
    (h : A*(x+1)*(y+1) = B*x*y) :
    x ≤ (A+A*B)/(B-A) ∧ y ≤ (A+A*B)/(B-A) := by
  have hz : (A:ℤ)*(x+1)*(y+1) = B*x*y := by exact_mod_cast h
  have hp := pair_factor_identity (A:ℤ) B x y hz
  have hA : 0 < (A:ℤ) := by exact_mod_cast ha
  have fx : 0 < ((B:ℤ)-A)*x-A := by
    by_contra! hh
    have hh' := mul_nonpos_of_nonpos_of_nonneg hh (Int.natCast_nonneg y)
    have hc := mul_pos hA (show 0 < (x:ℤ)+1 by positivity)
    nlinarith only [hh',hc,hz]
  have fy : 0 < ((B:ℤ)-A)*y-A := by
    by_contra! hh
    have hh' := mul_nonpos_of_nonpos_of_nonneg hh (Int.natCast_nonneg x)
    have hc := mul_pos hA (show 0 < (y:ℤ)+1 by positivity)
    nlinarith only [hh',hc,hz]
  have hdx := mul_nonneg (le_of_lt fx) (show 0 ≤ ((B:ℤ)-A)*y-A-1 by omega)
  have hdy := mul_nonneg (le_of_lt fy) (show 0 ≤ ((B:ℤ)-A)*x-A-1 by omega)
  have bx : (x:ℤ)*((B:ℤ)-A) ≤ A+A*B := by nlinarith only [hdx,hp]
  have by' : (y:ℤ)*((B:ℤ)-A) ≤ A+A*B := by nlinarith only [hdy,hp]
  rw [← Nat.cast_sub hd.le] at bx by'
  exact ⟨(Nat.le_div_iff_mul_le (Nat.sub_pos_of_lt hd)).mpr (by exact_mod_cast bx),
    (Nat.le_div_iff_mul_le (Nat.sub_pos_of_lt hd)).mpr (by exact_mod_cast by')⟩

theorem pair_partner_divides {A B x y : ℕ} (h : A*(x+1)*(y+1)=B*x*y) :
    B*x-A*(x+1) ∣ A*(x+1) := by
  refine ⟨y,?_⟩
  rw [Nat.sub_mul]
  have hh : B*x*y = A*(x+1)*y + A*(x+1) := by simpa [Nat.mul_add] using h.symm
  omega

/-- The kernel evaluates a bounded list of exponents, without factoring the partner. -/
def pairPowerTest (A B q low : ℕ) : Bool :=
  (List.range (Nat.log q ((A+A*B)/(B-A)) + 1)).any fun e =>
    decide (low ≤ q^e ∧ B*(q^e)-A*(q^e+1) ∣ A*(q^e+1))

theorem pairPowerTest_of_fit {A B q x y low : ℕ}
    (ha : 0 < A) (hd : A < B) (hq : 1 < q)
    (h : A*(x+1)*(y+1)=B*x*y)
    (hmin : low ≤ x ∧ low ≤ y)
    (hf : (∃ e : ℕ, x=q^e) ∨ ∃ e : ℕ, y=q^e) :
    pairPowerTest A B q low = true := by
  have hb := pair_numeric_bounds ha hd h
  unfold pairPowerTest
  rw [List.any_eq_true]
  rcases hf with ⟨e,rfl⟩ | ⟨e,rfl⟩
  · refine ⟨e,List.mem_range.mpr (by have := Nat.le_log_of_pow_le hq hb.1; omega),?_⟩
    simpa only [decide_eq_true_eq] using And.intro hmin.1 (pair_partner_divides h)
  · have h' : A*(q^e+1)*(x+1)=B*q^e*x := by simpa [Nat.mul_right_comm] using h
    refine ⟨e,List.mem_range.mpr (by have := Nat.le_log_of_pow_le hq hb.2; omega),?_⟩
    simpa only [decide_eq_true_eq] using And.intro hmin.2 (pair_partner_divides h')

theorem forced_tail_prime {A B p r s e f : ℕ} (hp : p.Prime)
    (hr : r.Prime) (hs : s.Prime) (hc : A.Coprime B) (hpA : p ∣ A)
    (h : A*(r^e+1)*(s^f+1)=B*r^e*s^f) : p=r ∨ p=s := by
  have hd : p ∣ B*r^e*s^f := h ▸ (hpA.trans (dvd_mul_right _ _)).trans (dvd_mul_right _ _)
  have hnot : ¬ p ∣ B := fun hh => hp.ne_one (Nat.eq_one_of_dvd_coprimes hc hpA hh)
  rcases hp.dvd_mul.mp hd with pbr | ps
  · rcases hp.dvd_mul.mp pbr with pb | pr
    · exact (hnot pb).elim
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp hr).mp (hp.dvd_of_dvd_pow pr))
  · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hp hs).mp (hp.dvd_of_dvd_pow ps))

end Erdos1052Nine
