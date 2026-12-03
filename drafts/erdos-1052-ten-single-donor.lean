import «erdos-1052-ten-strong-driver»
import «erdos-1052-ten-pair»
import «erdos-1052-wheel-heads»

/-! # A congruence sieve when all but one remaining bases are prescribed -/

namespace Erdos1052Ten
open Erdos1052Nine

theorem single_donor {s : SearchState} {l : List ℕ} {x hi : ℕ} {Q : Finset ℕ}
    (hf : s.Fit l) (hc : s.num.Coprime s.den) (ho : Odd s.num) (hb : 0<s.den)
    (hq : ∀q∈Q, q.Prime ∧ q∣s.num) (hcard : Q.card+1=l.length)
    (hx : x∈l) (hhi : x<hi) :
    x∈powersBelow Q hi ∨ 2^(s.den.factorization 2 - ∑q∈Q,(q+1).factorization 2) ∣ x+1 := by
  classical
  apply or_iff_not_imp_left.mpr
  intro hn
  obtain ⟨f,hf',inj⟩ := hf.forced_assignment hc Q hq
  let S := l.toFinset
  let F := Q.image f
  have hnod : l.Nodup := hf.sorted.imp (fun hh => ne_of_lt hh)
  have hxx : x∈S := List.mem_toFinset.mpr hx
  have hnot : x∉F := by
    intro hd
    obtain ⟨q,hm,heq⟩ := Finset.mem_image.mp hd
    obtain ⟨_,e,ep,he⟩ := hf' q hm
    apply hn
    rw [←heq,he]
    exact mem_powersBelow hm (hq q hm).1.two_le ep (by rwa [←he,heq])
  have hsubset : insert x F ⊆ S := by
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | h
    · exact hxx
    · obtain ⟨q,hm,rfl⟩ := Finset.mem_image.mp h
      exact List.mem_toFinset.mpr (hf' q hm).1
  have heq : insert x F = S := Finset.eq_of_subset_of_card_le hsubset (by
    rw [Finset.card_insert_of_notMem hnot, show F.card=Q.card from Finset.card_image_of_injOn inj,
      show S.card=l.length from List.toFinset_card_of_nodup hnod,hcard])
  have hsum := hf.binary_account ho hb.ne'
  have hsum' : (∑y ∈ S,(y+1).factorization 2) = s.den.factorization 2 := by
    simpa [S,List.sum_toFinset _ hnod] using hsum
  rw [←heq,Finset.sum_insert hnot,Finset.sum_image inj] at hsum'
  have hcap : (∑q∈Q,(f q+1).factorization 2) ≤ ∑q∈Q,(q+1).factorization 2 := by
    apply Finset.sum_le_sum
    intro q hm
    obtain ⟨_,e,_,he⟩ := hf' q hm
    have h2 : q≠2 := fun heq => ho.not_two_dvd_nat (heq ▸ (hq q hm).2)
    rw [he]
    exact power_binary_cap ((hq q hm).1.odd_of_ne_two h2) e
  apply (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.succ_ne_zero x)).mpr
  change s.den.factorization 2 - ∑q∈Q,(q+1).factorization 2 ≤ (x+1).factorization 2
  omega

def donorRange (low hi d : ℕ) : List ℕ :=
  ((List.range' (low/d) (hi/d+1-low/d)).map (fun j => d*j-1)).filter
    (fun x => decide (low≤x))

theorem mem_donorRange {x low hi d : ℕ} (hlo : low≤x) (hhi : x<hi) (hd : d∣x+1) :
    x∈donorRange low hi d := by
  have hh := Nat.mul_div_cancel' hd
  have hl : low/d ≤ (x+1)/d := Nat.div_le_div_right (by omega)
  have hr : (x+1)/d ≤ hi/d := Nat.div_le_div_right (by omega)
  exact List.mem_filter.mpr ⟨List.mem_map.mpr
    ⟨(x+1)/d,List.mem_range'_1.mpr ⟨hl,by omega⟩,by omega⟩,decide_eq_true hlo⟩

def narrowChoices {a : ℕ} (c : Residue a) (s : SearchState) (m low hi : ℕ)
    (Q : Finset ℕ) : List ℕ :=
  if Q.card+1=m ∧ binaryOrderChecked s.den=true ∧ ∀q∈Q, binaryOrderChecked (q+1)=true then
    let d := 2^(binaryOrderHint s.den - ∑q∈Q,binaryOrderHint (q+1))
    ((powersBelow Q hi).filter fun x => decide (low≤x)) ++ donorRange low hi d
  else if Q.card=m ∨ (fresh a s.num c Q && decide (Q.card+1=m)) then
    choices m low hi Q (fresh a s.num c Q)
  else headRange low hi

theorem mem_narrowChoices {a : ℕ} {c : Residue a} {s : SearchState} {m low hi x : ℕ}
    {xs : List ℕ} {Q : Finset ℕ} (hf : s.Fit (x::xs)) (hlen : (x::xs).length=m)
    (hc : s.num.Coprime s.den) (ho : Odd s.num) (hb : 0<s.den)
    (hq : ∀q∈Q, q.Prime ∧ q∣s.num) (hl : low≤x) (hu : x<hi) :
    x∈narrowChoices c s m low hi Q := by
  unfold narrowChoices
  split
  · rename_i hcond
    obtain ⟨hcard,hd,hq'⟩ := hcond
    obtain hknown | hdiv := single_donor hf hc ho hb hq (hcard.trans hlen.symm) (List.mem_cons_self ..) hu
    · exact List.mem_append.mpr (.inl (List.mem_filter.mpr ⟨hknown,decide_eq_true hl⟩))
    · apply List.mem_append.mpr
      apply Or.inr
      apply mem_donorRange hl hu
      have hh := Finset.sum_congr (s₁:=Q) rfl (fun q h => binaryOrderHint_eq (Nat.succ_pos q) (hq' q h))
      simpa only [binaryOrderHint_eq hb hd,hh] using hdiv
  · split
    · exact mem_choices hf hlen hc hq hl hu
    · obtain ⟨p,e,hp,h2,he,hh⟩ := hf.powers x (List.mem_cons_self ..)
      exact hh ▸ mem_headRange hp h2 he (hh ▸ hl) (hh ▸ hu)

end Erdos1052Ten
