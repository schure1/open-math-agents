import «erdos-1052-nine-driver»

/-! # The unsupported part of a lone donor's successor must divide the denominator -/

namespace Erdos1052Ten
open Erdos1052Nine

theorem donor_successor_dvd {s : SearchState} {x r : ℕ} {xs : List ℕ} {Q : Finset ℕ}
    (h : s.Fit (x::xs)) (hab : s.num.Coprime s.den) (hq : ∀q∈Q, q.Prime ∧ q∣s.num)
    (hcard : Q.card=xs.length) (hx : x.Coprime (Q.prod id))
    (hr : r∣x+1) (hcop : r.Coprime (Q.prod id)) : r∣s.den := by
  classical
  obtain ⟨f,hf,inj⟩ := h.forced_assignment hab Q hq
  have hQ q (hm : q∈Q) : q∣Q.prod id := Finset.dvd_prod_of_mem (f:=id) hm
  have hsub : Q.image f ⊆ xs.toFinset := by
    intro y hy
    obtain ⟨q,hm,rfl⟩ := Finset.mem_image.mp hy
    obtain ⟨hfmem,e,he,hy⟩ := hf q hm
    apply List.mem_toFinset.mpr
    rcases List.mem_cons.mp hfmem with heq | ht
    · have hqx : q∣x := heq ▸ (hy ▸ dvd_pow_self q he.ne')
      have hself : q.Coprime q := (hx.coprime_dvd_left hqx).coprime_dvd_right (hQ q hm)
      exact ((hq q hm).1.ne_one (by simpa using hself)).elim
    · exact ht
  have hnod : xs.Nodup := (List.pairwise_cons.mp h.sorted).2.imp (fun hh => ne_of_lt hh)
  have hall := Finset.eq_of_subset_of_card_le hsub (by
    rw [List.toFinset_card_of_nodup hnod,Finset.card_image_of_injOn inj,hcard])
  have htail : r.Coprime xs.prod := by
    apply Nat.coprime_list_prod_right_iff.mpr
    intro y hy
    obtain ⟨q,hm,heq⟩ := Finset.mem_image.mp (hall ▸ List.mem_toFinset.mpr hy)
    obtain ⟨_,e,_,hh⟩ := hf q hm
    rw [←heq,hh]
    exact (hcop.coprime_dvd_right (hQ q hm)).pow_right e
  have hrx : r.Coprime x := (show (x+1).Coprime x by simp).coprime_dvd_left hr
  have hdiv : r∣s.den*(x*xs.prod) := by
    have hd := hr.trans (dvd_mul_right (x+1) (s.num*(xs.map (·+1)).prod))
    have hbal := h.balance
    simp only [List.prod_cons,List.map_cons] at hbal
    rw [←hbal]
    simpa [Nat.mul_left_comm,Nat.mul_assoc,Nat.mul_comm] using hd
  exact (hrx.mul_right htail).dvd_of_dvd_mul_right hdiv

def removeSupport (support : ℕ) : ℕ → ℕ → ℕ
  | 0, n => n
  | k+1, n =>
    let d := n.gcd support
    if 1<d then removeSupport support k (n/d) else n

def successorSkip (s : SearchState) (m x : ℕ) : Bool :=
  let Q := s.active
  if Q.card+1=m ∧ s.num.Coprime s.den then
    let u := Q.prod id
    if x.Coprime u then
      let r := removeSupport u (x+1).log2 (x+1)
      decide (r∣x+1 ∧ r.Coprime u ∧ ¬r∣s.den)
    else false
  else false

theorem successorSkip_sound {s : SearchState} {n x : ℕ} {xs : List ℕ}
    (hh : successorSkip s (n+1) x=true) (hlen : xs.length=n) (h : s.Fit (x::xs)) : False := by
  unfold successorSkip at hh
  dsimp only at hh
  split at hh
  · rename_i cut
    split at hh
    · rename_i hx
      obtain ⟨hd,hc,hn⟩ := of_decide_eq_true hh
      exact hn (donor_successor_dvd h cut.2 (fun _ hq => active_sound hq) (by omega) hx hd hc)
    · contradiction
  · contradiction

end Erdos1052Ten
