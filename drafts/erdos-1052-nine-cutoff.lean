import «erdos-1052-nine-prefix»
import «erdos-1052-nine-tail»

/-! # Sound and executable charged cutoffs for arbitrary genuine odd-primary tails -/

namespace Erdos1052Nine

/-- Numeric necessary condition for all remaining components being at least X.
The arbitrary j supplies a verifiable valuation-threshold proposal. -/
def chargedBound (A B m X j : ℕ) (Q : Finset ℕ) : Prop :=
  let k := m-Q.card
  let C := ∑ q ∈ Q, (q+1).factorization 2
  let b := B.factorization 2
  let D := if C+k*j < b then max X (2^(j+1)-1) else X
  let w := fun q => max X q
  Q.card ≤ m ∧ (k=0 → b≤C) ∧
    B * ((∏ q ∈ Q, w q) * (if k=0 then 1 else X^(k-1)*D)) ≤
    A * ((∏ q ∈ Q, (w q+1)) * (if k=0 then 1 else (X+1)^(k-1)*(D+1)))

/-- Mandatory bases are selected from the actual fit, then removed from the
set of remaining prime powers. All factors and donor bounds are accounted for. -/
theorem Fits.chargedBound_of_lower {A B start used X j : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) (hA : Odd A) (hB : B ≠ 0)
    (Q : Finset ℕ) (hq : ∀ q ∈ Q, q.Prime ∧ q ∣ A)
    (hl : ∀ x ∈ l, X ≤ x) : chargedBound A B l.length X j Q := by
  classical
  obtain ⟨f,hf,inj⟩ := h.forced_assignment hab Q hq
  let S := l.toFinset
  let U := S \ Q.image f
  let C := ∑ q ∈ Q, (q+1).factorization 2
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
  have hw : ∀ q ∈ Q, max X q ≤ f q := by
    intro q hq'
    obtain ⟨hm,e,ep,he⟩ := hf q hq'
    exact max_le (hl _ hm) (he ▸ Nat.le_self_pow ep.ne' _)
  have hcaps : (∑ q ∈ Q, (f q+1).factorization 2) ≤ C := by
    apply Finset.sum_le_sum
    intro q hq'
    obtain ⟨_,e,_,he⟩ := hf q hq'
    have hd := (hq q hq').2
    have hq2 : q ≠ 2 := fun heq => hA.not_two_dvd_nat (heq ▸ hd)
    rw [he]
    exact power_binary_cap ((hq q hq').1.odd_of_ne_two hq2) _
  have hbudget : b ≤ C + ∑ y ∈ U, (y+1).factorization 2 := by dsimp [b]; omega
  change Q.card ≤ l.length ∧ (k=0 → b≤C) ∧ _
  refine ⟨hcount, ?_, ?_⟩
  · intro hk
    have he : U = ∅ := Finset.card_eq_zero.mp (hUcard.trans hk)
    simpa [he] using hbudget
  · change B * ((∏ q ∈ Q, max X q) * (if k=0 then 1 else X^(k-1)*D)) ≤
        A * ((∏ q ∈ Q, (max X q+1)) * (if k=0 then 1 else (X+1)^(k-1)*(D+1)))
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
        charged_donor_cutoff Q U f (max X) hd hfpos hupos hw hUX hD hbal'

/-- A fast proposal for the order at two. Its output is checked by two exact
divisibility tests before any row is rejected. -/
def binaryOrderHint (n : ℕ) : ℕ := (n.gcd (2^(n.log2+1))).log2

def binaryOrderChecked (n : ℕ) : Bool :=
  let v := binaryOrderHint n
  decide (2^v ∣ n ∧ ¬2^(v+1) ∣ n)

theorem binaryOrderHint_eq {n : ℕ} (hn : 0<n) (h : binaryOrderChecked n = true) :
    binaryOrderHint n = n.factorization 2 := by
  have h' : 2^(binaryOrderHint n) ∣ n ∧ ¬2^(binaryOrderHint n+1) ∣ n :=
    of_decide_eq_true h
  have h₁ := (Nat.prime_two.pow_dvd_iff_le_factorization hn.ne').mp h'.1
  have h₂ : ¬binaryOrderHint n+1 ≤ n.factorization 2 :=
    fun hx => h'.2 ((Nat.prime_two.pow_dvd_iff_le_factorization hn.ne').mpr hx)
  omega

def chargedOK (A B m X : ℕ) (Q : Finset ℕ) : Bool :=
  let k := m-Q.card
  let C := ∑ q ∈ Q, binaryOrderHint (q+1)
  let b := binaryOrderHint B
  let j := (b-C-1)/k
  let D := if C+k*j < b then max X (2^(j+1)-1) else X
  let w := fun q => max X q
  if (binaryOrderChecked B = true ∧ ∀ q ∈ Q, binaryOrderChecked (q+1) = true) then
    decide (Q.card ≤ m ∧ (k=0 → b≤C) ∧
      B * ((∏ q ∈ Q, w q) * (if k=0 then 1 else X^(k-1)*D)) ≤
      A * ((∏ q ∈ Q, (w q+1)) * (if k=0 then 1 else (X+1)^(k-1)*(D+1))))
  else true

theorem Fits.chargedOK_of_lower {A B start used X : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hab : A.Coprime B) (hA : Odd A) (hB : 0<B)
    (Q : Finset ℕ) (hq : ∀ q ∈ Q, q.Prime ∧ q ∣ A)
    (hl : ∀ x ∈ l, X ≤ x) : chargedOK A B l.length X Q = true := by
  unfold chargedOK
  split
  · rename_i checks
    have hC : (∑ q ∈ Q, binaryOrderHint (q+1)) = ∑ q ∈ Q, (q+1).factorization 2 :=
      Finset.sum_congr rfl (fun q hq => binaryOrderHint_eq (Nat.succ_pos _) (checks.2 q hq))
    simp only [binaryOrderHint_eq hB checks.1, hC, decide_eq_true_eq]
    exact h.chargedBound_of_lower hab hA hB.ne' Q hq hl
  · rfl

end Erdos1052Nine
