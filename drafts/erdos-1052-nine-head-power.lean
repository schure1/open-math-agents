import «erdos-1052-nine-tail»
import Mathlib.Data.Nat.Log
import Mathlib.Data.Nat.Prime.Pow

/-! # Necessary prime-power tests for the next odd component -/

namespace Erdos1052Nine

/-- A prime input needs no logarithm. An odd composite survives only if it is
exactly a power of its least prime divisor. -/
def oddPowerHead (x : ℕ) : Bool :=
  x % 2 == 1 && 1 < x && (let p := x.minFac; p == x || p ^ (Nat.log p x) == x)

theorem oddPowerHead_of_power {p e : ℕ} (hp : p.Prime) (ho : p ≠ 2) (he : 0 < e) :
    oddPowerHead (p^e) = true := by
  have hodd := ((hp.odd_of_ne_two ho).pow : Odd (p^e))
  simp [oddPowerHead, Nat.odd_iff.mp hodd, one_lt_pow' hp.one_lt he.ne',
    hp.pow_minFac he.ne', Nat.log_pow hp.one_lt]

theorem Fits.oddPowerHead_of_mem {A B start used x : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hx : x ∈ l) : oddPowerHead x = true := by
  obtain ⟨p,e,hp,ho,he,rfl⟩ := h.powers x hx
  exact oddPowerHead_of_power hp ho he

theorem head_rejects_nonpower {A B start used x : ℕ} {xs : List ℕ}
    (reject : oddPowerHead x = false) (h : Fits A B start used (x::xs)) : False := by
  simpa [reject] using h.oddPowerHead_of_mem List.mem_cons_self

/-- Any integer can propose a factor. A coprime split into two nontrivial
parts witnesses an impossible head without factoring or certifying a prime. -/
def splitHead (x witness : ℕ) : Bool :=
  let d := x.gcd witness
  let f := x / d
  1 < d && 1 < f && d.gcd f == 1

private theorem prime_dvd_nontrivial_part {p e d : ℕ} (hp : p.Prime)
    (hd : d ∣ p^e) (ht : 1 < d) : p ∣ d := by
  obtain ⟨k,_,rfl⟩ := (Nat.dvd_prime_pow hp).mp hd
  cases k with
  | zero => simp at ht
  | succ k => exact dvd_pow_self _ (by omega)

theorem Fits.splitHead_rejects {A B start used x w : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hx : x ∈ l) (hs : splitHead x w = true) : False := by
  obtain ⟨p,e,hp,_,_,rfl⟩ := h.powers x hx
  let d := (p^e).gcd w
  have hd : d ∣ p^e := Nat.gcd_dvd_left _ _
  have hf : p^e/d ∣ p^e := ⟨d, (Nat.div_mul_cancel hd).symm⟩
  obtain ⟨⟨h1,h2⟩,h3⟩ : (1 < d ∧ 1 < p^e/d) ∧ d.gcd (p^e/d) = 1 := by
    simpa [splitHead,d] using hs
  have hcommon := Nat.dvd_gcd (prime_dvd_nontrivial_part hp hd h1)
    (prime_dvd_nontrivial_part hp hf h2)
  exact hp.not_dvd_one (h3 ▸ hcommon)

end Erdos1052Nine
