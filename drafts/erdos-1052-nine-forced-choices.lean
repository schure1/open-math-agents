import «erdos-1052-nine-tail»
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Nat.Log

/-! # A logarithmic list of choices when all remaining bases are forced -/

namespace Erdos1052Nine

theorem Fits.head_forced_of_full {A B start used x : ℕ} {xs : List ℕ}
    (h : Fits A B start used (x::xs)) (hab : A.Coprime B) (Q : Finset ℕ)
    (hq : ∀ q ∈ Q, q.Prime ∧ q ∣ A) (hfull : Q.card = (x::xs).length) :
    ∃ q ∈ Q, ∃ e : ℕ, 0 < e ∧ x = q^e := by
  classical
  obtain ⟨f, hf, hi⟩ := h.forced_assignment hab Q hq
  have hn : (x::xs).Nodup := h.sorted.imp (fun hh => ne_of_lt hh)
  have hsub : Q.image f ⊆ (x::xs).toFinset := by
    intro y hy
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hy
    exact List.mem_toFinset.mpr (hf p hp).1
  have heq : Q.image f = (x::xs).toFinset := by
    apply Finset.eq_of_subset_of_card_le hsub
    rw [Finset.card_image_of_injOn hi, List.toFinset_card_of_nodup hn, hfull]
  have hx : x ∈ Q.image f := heq ▸ List.mem_toFinset.mpr (List.mem_cons_self ..)
  obtain ⟨q, hq', he⟩ := Finset.mem_image.mp hx
  exact ⟨q, hq', he ▸ (hf q hq').2⟩

private def listedBases : ℕ → Finset ℕ → List ℕ
  | 0, _ => []
  | k+1, Q => let q := Q.sup id; q :: listedBases k (Q.erase q)

private theorem mem_listedBases {p : ℕ} (k : ℕ) (Q : Finset ℕ)
    (hp : p ∈ Q) (hk : Q.card ≤ k) : p ∈ listedBases k Q := by
  induction k generalizing Q with
  | zero => have := Finset.card_pos.mpr ⟨p,hp⟩; omega
  | succ k ih =>
    by_cases he : p = Q.sup id
    · exact List.mem_cons.mpr (Or.inl he)
    · apply List.mem_cons_of_mem
      have hmax : Q.sup id ∈ Q := by
        simpa only [Set.image_id, Finset.mem_coe] using
          (Finset.sup_mem_of_nonempty (f := id) (show Q.Nonempty from ⟨p,hp⟩))
      exact ih _ (Finset.mem_erase.mpr ⟨he,hp⟩)
        (by rw [Finset.card_erase_of_mem hmax]; omega)

def powersBelow (Q : Finset ℕ) (upper : ℕ) : List ℕ :=
  (listedBases Q.card Q).flatMap fun q =>
    ((List.range (upper.log2 + 1)).map (fun e => q^e)).filter
      (fun x => decide (1 < x ∧ x < upper))

theorem mem_powersBelow {q e upper : ℕ} {Q : Finset ℕ}
    (hq : q ∈ Q) (hq2 : 2 ≤ q) (he : 0 < e) (hupper : q^e < upper) :
    q^e ∈ powersBelow Q upper := by
  have he' := Nat.le_log_of_pow_le (by decide : 1<2)
    ((Nat.pow_le_pow_left hq2 e).trans hupper.le)
  rw [← Nat.log2_eq_log_two] at he'
  have hx : 1 < q^e := Nat.one_lt_pow he.ne' (by omega)
  apply List.mem_flatMap.mpr
  refine ⟨q, mem_listedBases _ Q hq le_rfl, List.mem_filter.mpr ⟨?_, by simp [hx, hupper]⟩⟩
  exact List.mem_map.mpr ⟨e, List.mem_range.mpr (by omega), rfl⟩

theorem Fits.head_mem_powersBelow {A B start used x upper : ℕ} {xs : List ℕ}
    (h : Fits A B start used (x::xs)) (hab : A.Coprime B) (Q : Finset ℕ)
    (hq : ∀ q ∈ Q, q.Prime ∧ q ∣ A) (hfull : Q.card = (x::xs).length)
    (hupper : x < upper) : x ∈ powersBelow Q upper := by
  obtain ⟨q,hq',e,he,rfl⟩ := h.head_forced_of_full hab Q hq hfull
  exact mem_powersBelow hq' (hq q hq').1.two_le he hupper

#print axioms Fits.head_mem_powersBelow

example : (powersBelow ({3,5}:Finset ℕ) 100).length = 6 := by decide +kernel

end Erdos1052Nine
