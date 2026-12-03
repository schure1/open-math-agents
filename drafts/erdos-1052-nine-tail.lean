import «erdos-1052-nine-sorted»
import Mathlib.Data.Nat.GCD.BigOperators

/-! # Genuine odd prime-power tails in the reduced unitary balance -/

namespace Erdos1052Nine

structure Fits (A B start used : ℕ) (l : List ℕ) : Prop where
  sorted : l.Pairwise (· < ·)
  powers : ∀ x ∈ l, ∃ p e : ℕ, p.Prime ∧ p ≠ 2 ∧ 0 < e ∧ x = p^e
  lower : ∀ x ∈ l, start ≤ x
  coprime : l.Pairwise Nat.Coprime
  unused : ∀ x ∈ l, used.Coprime x
  balance : A*(l.map (·+1)).prod = B*l.prod

private theorem component_base_info {n p : ℕ} (hp : p ∈ oddBases n) :
    p.Prime ∧ p ≠ 2 ∧ 0 < n.factorization p := by
  obtain ⟨h2, hp⟩ := Finset.mem_erase.mp hp
  obtain ⟨hprime, hd, hn⟩ := Nat.mem_primeFactors.mp hp
  exact ⟨hprime, h2, hprime.factorization_pos_of_dvd hn hd⟩

theorem actual_fits {n r : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = r) (hr : 2 ≤ r) :
    ∃ l : List ℕ, l.length = r ∧
      Fits (2^(n.factorization 2)+1) (2^(n.factorization 2+1)) 3 1 l := by
  let w := (oddBases n).val.map (component n)
  let l := w.sort (·≤·)
  have hl : (l : Multiset ℕ) = w := Multiset.sort_eq _ _
  have hmem : ∀ x ∈ l, ∃ p ∈ oddBases n, component n p = x := by
    intro x hx
    exact Multiset.mem_map.mp ((Multiset.mem_sort (·≤·)).mp hx)
  have hnod : w.Nodup := by
    apply Multiset.Nodup.map_on _ (oddBases n).nodup
    intro p hp q hq h
    obtain ⟨pp, _, ep⟩ := component_base_info hp
    obtain ⟨pq, _, _⟩ := component_base_info hq
    apply (Nat.prime_dvd_prime_iff_eq pp pq).mp
    apply pp.dvd_of_dvd_pow
    change p ∣ component n q
    rw [← h]
    exact dvd_pow_self p ep.ne'
  have hnl : l.Nodup := by
    change (l : Multiset ℕ).Nodup
    rw [hl]
    exact hnod
  refine ⟨l, by simpa [l, w] using hc, ?_⟩
  constructor
  · exact ((Multiset.pairwise_sort w (·≤·)).sortedLE.sortedLT_of_nodup hnl).pairwise
  · intro x hx
    obtain ⟨p, hp, rfl⟩ := hmem x hx
    obtain ⟨pp, h2, he⟩ := component_base_info hp
    exact ⟨p, n.factorization p, pp, h2, he, rfl⟩
  · intro x hx
    obtain ⟨p, hp, rfl⟩ := hmem x hx
    obtain ⟨pp, h2, he⟩ := component_base_info hp
    have h := pp.two_le
    exact Nat.le_trans (by omega : 3 ≤ p) (Nat.le_self_pow he.ne' _)
  · apply hnl.pairwise_of_forall_ne
    intro x hx y hy hne
    obtain ⟨p, hp, rfl⟩ := hmem x hx
    obtain ⟨q, hq, rfl⟩ := hmem y hy
    exact Nat.coprime_pow_primes _ _ (component_base_info hp).1 (component_base_info hq).1
      (fun h => hne (congrArg (component n) h))
  · simp
  · have hprod : l.prod = ∏ p ∈ oddBases n, component n p := by
      have h := congrArg Multiset.prod hl
      simpa only [Multiset.prod_coe, w, Finset.prod_map_val] using h
    have hincr : (l.map (·+1)).prod = ∏ p ∈ oddBases n, (1+component n p) := by
      have h := congrArg (fun m : Multiset ℕ => (m.map (·+1)).prod) hl
      simpa only [Multiset.map_coe, Multiset.prod_coe, w, Multiset.map_map,
        Function.comp_def, Nat.add_comm _ 1, Finset.prod_map_val] using h
    rw [hprod, hincr]
    exact (actual_balance_of_two hn (by omega)).2

theorem actual_nine_fits {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) :
    ∃ l : List ℕ, l.length = 9 ∧
      Fits (2^(n.factorization 2)+1) (2^(n.factorization 2+1)) 3 1 l :=
  actual_fits hn hc (by decide)

theorem Fits.odd_of_mem {A B start used x : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hx : x ∈ l) : Odd x := by
  obtain ⟨p, e, hp, h2, _, rfl⟩ := h.powers x hx
  exact (hp.odd_of_ne_two h2).pow

theorem step_fits {A B start used x : ℕ} {xs : List ℕ}
    (h : Fits A B start used (x :: xs)) :
    let g := (A*(x+1)).gcd (B*x)
    Fits ((A*(x+1))/g) ((B*x)/g) (x+2) (used*x) xs := by
  dsimp only
  obtain ⟨hbefore, hsort⟩ := List.pairwise_cons.mp h.sorted
  obtain ⟨hrel, hcop⟩ := List.pairwise_cons.mp h.coprime
  refine ⟨hsort, fun y hy => h.powers y (List.mem_cons_of_mem _ hy), ?_, hcop, ?_, ?_⟩
  · intro y hy
    obtain ⟨u, hu⟩ := h.odd_of_mem (List.mem_cons_self ..)
    obtain ⟨v, hv⟩ := h.odd_of_mem (List.mem_cons_of_mem _ hy)
    have := hbefore y hy
    omega
  · intro y hy
    exact (h.unused y (List.mem_cons_of_mem _ hy)).mul_left (hrel y hy)
  · let g := (A*(x+1)).gcd (B*x)
    change A*(x+1)/g * _ = B*x/g * _
    by_cases hz : g = 0
    · simp [hz]
    apply Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hz)
    have h1 : g * (A*(x+1) / g) = A*(x+1) :=
      Nat.mul_div_cancel' (Nat.gcd_dvd_left ..)
    have h2 : g * (B*x / g) = B*x := Nat.mul_div_cancel' (Nat.gcd_dvd_right ..)
    rw [← Nat.mul_assoc, ← Nat.mul_assoc, h1, h2]
    simpa only [List.map_cons, List.prod_cons, Nat.mul_assoc] using h.balance

#print axioms actual_nine_fits
#print axioms step_fits

private theorem prime_dvd_list_product {p : ℕ} (hp : p.Prime) (l : List ℕ)
    (hd : p ∣ l.prod) : ∃ x ∈ l, p ∣ x := by
  induction l with
  | nil => exact (hp.not_dvd_one (by simpa using hd)).elim
  | cons x xs ih =>
      obtain hx | hxs := hp.dvd_mul.mp (show p ∣ x * xs.prod from hd)
      · exact ⟨x, List.mem_cons_self .., hx⟩
      · obtain ⟨y, hy, hpy⟩ := ih hxs
        exact ⟨y, List.mem_cons_of_mem _ hy, hpy⟩

/-- Each certified prime dividing the reduced numerator consumes its own
remaining prime-power slot. The total map is only constrained on Q. -/
theorem Fits.forced_assignment {A B start used : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) (Q : Finset ℕ)
    (hq : ∀ q ∈ Q, q.Prime ∧ q ∣ A) :
    ∃ f : ℕ → ℕ, (∀ q ∈ Q, f q ∈ l ∧ ∃ e, 0 < e ∧ f q = q^e) ∧
      Set.InjOn f (↑Q : Set ℕ) := by
  classical
  have select : ∀ q ∈ Q, ∃ x ∈ l, ∃ e, 0 < e ∧ x = q^e := by
    intro q hqmem
    obtain ⟨qp, qd⟩ := hq q hqmem
    have hd : q ∣ B*l.prod := h.balance ▸ qd.trans (dvd_mul_right A _)
    have ht := (hab.coprime_dvd_left qd).dvd_of_dvd_mul_left hd
    obtain ⟨x, hx, qx⟩ := prime_dvd_list_product qp l ht
    obtain ⟨p,e,pp,_,he,rfl⟩ := h.powers x hx
    have eq := (Nat.prime_dvd_prime_iff_eq qp pp).mp (qp.dvd_of_dvd_pow qx)
    exact ⟨p^e,hx,e,he,eq ▸ rfl⟩
  choose! f hf using select
  refine ⟨f, hf, ?_⟩
  intro u hu v hv heq
  obtain ⟨_, e, ep, he⟩ := hf u hu
  obtain ⟨_, d, _, hd⟩ := hf v hv
  obtain ⟨pu, _⟩ := hq u hu
  obtain ⟨pv, _⟩ := hq v hv
  apply (Nat.prime_dvd_prime_iff_eq pu pv).mp
  apply pu.dvd_of_dvd_pow (n := d)
  rw [← hd, ← heq, he]
  exact dvd_pow_self u ep.ne'

#print axioms Fits.forced_assignment

theorem Fits.num_dvd_product {A B start used : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) : A ∣ l.prod :=
  hab.dvd_of_dvd_mul_left (h.balance ▸ dvd_mul_right A _)

theorem Fits.num_coprime_used {A B start used : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) : A.Coprime used :=
  (Nat.coprime_list_prod_right_iff.mpr h.unused).symm.coprime_dvd_left
    (h.num_dvd_product hab)

theorem step_fits_base {A B start used x q : ℕ} {xs : List ℕ}
    (h : Fits A B start used (x :: xs)) (hqx : q ∣ x) :
    let g := (A*(x+1)).gcd (B*x)
    Fits ((A*(x+1))/g) ((B*x)/g) (x+2) (used*q) xs := by
  have hs := step_fits h
  exact { hs with unused := fun y hy =>
    (hs.unused y hy).coprime_dvd_left (Nat.mul_dvd_mul_left used hqx) }

/-- Every power dividing the reduced numerator lies entirely in the selected
component when its base divides that component. -/
theorem Fits.power_dvd_component {A B start used q x t : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) (hx : x ∈ l)
    (hqx : q ∣ x) (hpow : q^t ∣ A) : q^t ∣ x := by
  have hnod : l.Nodup := h.sorted.imp (fun a => ne_of_lt a)
  have hrest : q.Coprime (l.erase x).prod := by
    apply Nat.coprime_list_prod_right_iff.mpr
    intro y hy
    have hy' := List.mem_of_mem_erase hy
    have hne : x ≠ y := by
      rintro rfl
      exact hnod.not_mem_erase hy
    haveI : Std.Symm Nat.Coprime := ⟨fun _ _ hc => hc.symm⟩
    exact (h.coprime.forall hx hy' hne).coprime_dvd_left hqx
  have hd := hpow.trans (h.num_dvd_product hab)
  rw [← List.prod_erase hx] at hd
  exact (hrest.pow_left t).dvd_of_dvd_mul_right hd

#print axioms Fits.power_dvd_component

end Erdos1052Nine
