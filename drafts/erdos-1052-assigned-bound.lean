import «erdos-1052-nine-prefix»
import Mathlib.Data.Nat.Log
import «erdos-1052-nine-tail»

/-! # Prime-by-prime bounds on assigned primary factors -/

namespace Erdos1052Nine

/-- Numeric necessary condition for all remaining components being at least X.
The arbitrary j supplies a verifiable valuation-threshold proposal. -/
def assignedBound (A B m X j : ℕ) (Q : Finset ℕ) (floor charge : ℕ → ℕ) : Prop :=
  let k := m-Q.card
  let C := ∑ q ∈ Q, charge q
  let b := B.factorization 2
  let D := if C+k*j < b then max X (2^(j+1)-1) else X
  let w := fun q => max X (floor q)
  Q.card ≤ m ∧ (k=0 → b≤C) ∧
    B * ((∏ q ∈ Q, w q) * (if k=0 then 1 else X^(k-1)*D)) ≤
    A * ((∏ q ∈ Q, (w q+1)) * (if k=0 then 1 else (X+1)^(k-1)*(D+1)))

/-- Mandatory bases are selected from the actual fit, then removed from the
set of remaining prime powers. All factors and donor bounds are accounted for. -/
theorem Fits.assignedBound_of_lower {A B start used X j : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) (hA : Odd A) (hB : B ≠ 0)
    (Q : Finset ℕ) (hq : ∀ q ∈ Q, q.Prime ∧ q ∣ A)
    (floor charge : ℕ → ℕ)
    (hfloor : ∀ q ∈ Q, ∀ x ∈ l, ∀ e : ℕ, 0 < e → x=q^e → floor q ≤ x)
    (hcharge : ∀ q ∈ Q, ∀ x ∈ l, ∀ e : ℕ, 0 < e → x=q^e → (x+1).factorization 2 ≤ charge q)
    (hl : ∀ x ∈ l, X ≤ x) : assignedBound A B l.length X j Q floor charge := by
  classical
  obtain ⟨f,hf,inj⟩ := h.forced_assignment hab Q hq
  let S := l.toFinset
  let U := S \ Q.image f
  let C := ∑ q ∈ Q, charge q
  let b := B.factorization 2
  let k := l.length-Q.card
  let D := if C+k*j < b then max X (2^(j+1)-1) else X
  have hn : l.Nodup := h.sorted.imp (fun hh => ne_of_lt hh)
  have hs : Q.image f ⊆ S := by
    intro x hx
    obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp hx
    exact List.mem_toFinset.mpr (hf q hq).1
  have hFcard : (Q.image f).card = Q.card := Finset.card_image_of_injOn inj
  have hScard : S.card = l.length := List.toFinset_card_of_nodup hn
  have hUcard : U.card = k := by simp [U, k, Finset.card_sdiff_of_subset hs, hScard, hFcard]
  have hcount := Finset.card_le_card hs
  rw [hFcard,hScard] at hcount
  have hpart (g : ℕ → ℕ) :
      (∏ x ∈ S, g x) = (∏ q ∈ Q, g (f q)) * ∏ y ∈ U, g y := by
    rw [← Finset.prod_sdiff hs, Finset.prod_image inj, Nat.mul_comm]
  have hadd (g : ℕ → ℕ) :
      (∑ x ∈ S, g x) = (∑ q ∈ Q, g (f q)) + ∑ y ∈ U, g y := by
    rw [← Finset.sum_sdiff hs, Finset.sum_image inj, Nat.add_comm]
  have hbal : A * (∏ x ∈ S, (x+1)) = B * S.prod id := by
    simpa [S, List.prod_toFinset _ hn] using h.balance
  have hbal' := hbal
  rw [hpart (·+1), hpart id] at hbal'
  have ho : ∀ x ∈ S, Odd x := fun _ hx => h.odd_of_mem (List.mem_toFinset.mp hx)
  have hv := prefix_binary_budget S hA hB ho hbal
  rw [hadd] at hv
  have hfpos : ∀ q ∈ Q, 0 < f q := by
    intro q hq'
    obtain ⟨_,e,_,he⟩ := hf q hq'
    rw [he]
    exact pow_pos (hq q hq').1.pos _
  have hupos : ∀ y ∈ U, 0 < y := by
    intro y hy
    obtain ⟨z,hz⟩ := ho y (Finset.mem_sdiff.mp hy).1
    omega
  have hUX : ∀ y ∈ U, X ≤ y :=
    fun _ hy => hl _ (List.mem_toFinset.mp (Finset.mem_sdiff.mp hy).1)
  have hw : ∀ q ∈ Q, max X (floor q) ≤ f q := by
    intro q hq'
    obtain ⟨hm,e,ep,he⟩ := hf q hq'
    exact max_le (hl _ hm) (hfloor q hq' _ hm e ep he)
  have hcaps : (∑ q ∈ Q, (f q+1).factorization 2) ≤ C := by
    apply Finset.sum_le_sum
    intro q hq'
    obtain ⟨hm,e,ep,he⟩ := hf q hq'
    exact hcharge q hq' _ hm e ep he
  have hbudget : b ≤ C + ∑ y ∈ U, (y+1).factorization 2 := by dsimp [b]; omega
  change Q.card ≤ l.length ∧ (k=0 → b≤C) ∧ _
  refine ⟨hcount, ?_, ?_⟩
  · intro hk
    have he : U = ∅ := Finset.card_eq_zero.mp (hUcard.trans hk)
    simpa [he] using hbudget
  · change B * ((∏ q ∈ Q, max X (floor q)) * (if k=0 then 1 else X^(k-1)*D)) ≤
        A * ((∏ q ∈ Q, (max X (floor q)+1)) * (if k=0 then 1 else (X+1)^(k-1)*(D+1)))
    by_cases hk : k=0
    · have he : U = ∅ := Finset.card_eq_zero.mp (hUcard.trans hk)
      simpa [hk] using prefix_minima Q hfpos hw (show
          A*(∏ q ∈ Q, (f q+1))=B*∏ q ∈ Q, f q by simpa [he] using hbal')
    · have hex : ∃ d ∈ U, D ≤ d := by
        by_cases hg : C+k*j < b
        · obtain ⟨d,hd,ht⟩ := free_binary_donor U hbudget (by simpa [hUcard] using hg)
          exact ⟨d,hd,by simp only [D, if_pos hg]; exact max_le (hUX d hd) (by omega)⟩
        · obtain ⟨d,hd⟩ := Finset.card_pos.mp (show 0<U.card by omega)
          exact ⟨d,hd,by simpa [D, hg] using hUX d hd⟩
      obtain ⟨d,hd,hD⟩ := hex
      simpa [hk, hUcard] using
        charged_donor_cutoff Q U f (fun q => max X (floor q)) hd hfpos hupos hw hUX hD hbal'

/-- A named prime's remaining primary is at least its mandatory numerator power
and at least the first power meeting the ordered prefix threshold. -/
theorem Fits.powerFloor {A B start used q x e t : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) (hq : q.Prime) (hx : x ∈ l)
    (he : 0 < e) (hshape : x=q^e) (hd : q^t ∣ A) :
    q^(max t (Nat.clog q start)) ≤ x := by
  have hqx : q ∣ x := hshape ▸ dvd_pow_self q he.ne'
  have hval := h.power_dvd_component hab hx hqx hd
  have hpos : 0<x := hshape ▸ pow_pos hq.pos _
  have ht : t ≤ e := (Nat.pow_le_pow_iff_right hq.one_lt).mp (hshape ▸ Nat.le_of_dvd hpos hval)
  have hs : Nat.clog q start ≤ e := Nat.clog_le_of_le_pow (hshape ▸ h.lower x hx)
  rw [hshape]
  exact Nat.pow_le_pow_right hq.pos (max_le ht hs)

end Erdos1052Nine
