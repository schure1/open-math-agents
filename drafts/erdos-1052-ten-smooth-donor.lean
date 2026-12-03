import «erdos-1052-ten-successor-support»
import «erdos-1052-ten-single-donor»
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Nat.Factorization.Basic

/-! # Enumerating the possible successors of the last unnamed component -/

namespace Erdos1052Ten
open Erdos1052Nine

/-- Generate bounded products by assigning an allowed power to each listed prime.
    The smaller bound on the recursive tail avoids building oversized products. -/
private def smoothProducts (allow : ℕ → ℕ → Bool) : List ℕ → ℕ → List ℕ
  | [], _ => [1]
  | p::ps, hi =>
    (List.range (Nat.log p hi+1)).flatMap fun e =>
      let v := p^e
      if allow p v then (smoothProducts allow ps (hi/v)).map (v*·) else []

private theorem mem_smoothProducts (allow : ℕ → ℕ → Bool) (ps : List ℕ) {z hi : ℕ}
    (hz : 0<z) (hhi : z≤hi) (hp : ∀p∈ps,p.Prime)
    (hs : ∀p : ℕ, p.Prime → p∣z → p∈ps)
    (ha : ∀p∈ps, ∀e : ℕ, p^e∣z → allow p (p^e)=true) :
    z∈smoothProducts allow ps hi := by
  induction ps generalizing z hi with
  | nil =>
    have he : z=1 := by
      by_contra h
      have hprime := Nat.minFac_prime h
      simpa using hs _ hprime (Nat.minFac_dvd z)
    simp [he,smoothProducts]
  | cons p ps ih =>
    let e := z.factorization p
    let v := p^e
    let t := z/v
    have pp := hp p (by simp)
    have hv : v∣z := Nat.ordProj_dvd z p
    have vt : v*t=z := Nat.mul_div_cancel' hv
    have tv : t∣z := Nat.ordCompl_dvd z p
    have ht : 0<t := Nat.ordCompl_pos p hz.ne'
    have hvp : 0<v := pow_pos pp.pos _
    have he : e < Nat.log p hi + 1 := Nat.lt_succ_of_le <|
      Nat.le_log_of_pow_le pp.one_lt ((Nat.le_of_dvd hz hv).trans hhi)
    have hh : t≤hi/v := (Nat.le_div_iff_mul_le hvp).mpr (by rwa [Nat.mul_comm,vt])
    have htmem := ih (z:=t) (hi:=hi/v) ht hh (fun q hq => hp q (by simp [hq]))
      (fun q hq hd => by
        rcases List.mem_cons.mp (hs q hq (hd.trans tv)) with h | h
        · subst q
          exact (Nat.not_dvd_ordCompl pp hz.ne' hd).elim
        · exact h)
      (fun q hq j hd => ha q (by simp [hq]) j (hd.trans tv))
    apply List.mem_flatMap.mpr
    refine ⟨e,List.mem_range.mpr he,?_⟩
    simp only [ha p (by simp) e hv, if_true]
    exact List.mem_map.mpr ⟨t,htmem,vt⟩

private def extractBases : ℕ → Finset ℕ → List ℕ
  | 0, _ => []
  | k+1, P =>
    let p := P.sup id
    if p∈P then p :: extractBases k (P.erase p) else []

private theorem mem_extractBases {P : Finset ℕ} {p k : ℕ} (h : P.card≤k) :
    p∈extractBases k P ↔ p∈P := by
  induction k generalizing P with
  | zero =>
    have hh := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero h)
    simp [hh,extractBases]
  | succ k ih =>
    unfold extractBases
    by_cases hm : P.sup id ∈ P
    · simp only [hm,if_true,List.mem_cons]
      rw [ih (by rw [Finset.card_erase_of_mem hm]; omega),Finset.mem_erase]
      constructor
      · rintro (rfl|⟨_,h⟩)
        · exact hm
        · exact h
      · intro hp
        by_cases he : p=P.sup id
        · exact .inl he
        · exact .inr ⟨he,hp⟩
    · simp only [hm,if_false,List.not_mem_nil,false_iff]
      intro hp
      apply hm
      simpa only [Set.image_id,Finset.mem_coe] using
        (Finset.sup_mem_of_nonempty (f:=id) (show P.Nonempty from ⟨_,hp⟩))

/-- When d divides x+1, enumerate the quotient (x+1)/d using only prime powers
    from the named bases or from the current denominator. -/
def smoothDonorHeads (B low hi d : ℕ) (Q : Finset ℕ) : List ℕ :=
  let P := Q ∪ B.primeFactors
  let ps := extractBases P.card P
  let allow := fun p v => decide (p∈Q ∨ d*v∣B)
  ((smoothProducts allow ps (hi/d)).map (fun z => d*z-1)).filter
    (fun x => decide (low≤x ∧ x<hi))

theorem mem_smoothDonorHeads {s : SearchState} {x low hi d : ℕ} {xs : List ℕ} {Q : Finset ℕ}
    (h : s.Fit (x::xs)) (hab : s.num.Coprime s.den) (hb : s.den≠0)
    (hq : ∀q∈Q, q.Prime ∧ q∣s.num) (hcard : Q.card=xs.length)
    (hx : x.Coprime (Q.prod id)) (hdcop : d.Coprime (Q.prod id))
    (hd : d∣x+1) (hlo : low≤x) (hhi : x<hi) :
    x∈smoothDonorHeads s.den low hi d Q := by
  let z := (x+1)/d
  let P := Q ∪ s.den.primeFactors
  let ps := extractBases P.card P
  have dz : d*z=x+1 := Nat.mul_div_cancel' hd
  have hpz : 0<z := by
    apply Nat.pos_of_ne_zero
    intro hzero
    rw [hzero,Nat.mul_zero] at dz
    exact Nat.succ_ne_zero x dz.symm
  have hallowed (p : ℕ) (hp : p.Prime) (hn : p∉Q) (e : ℕ) (hv : p^e∣z) :
      d*p^e ∣ s.den := by
    have cop : p.Coprime (Q.prod id) := Nat.coprime_prod_right_iff.mpr fun q hm =>
      hp.coprime_iff_not_dvd.mpr fun hh => hn (((hq q hm).1.eq_one_or_self_of_dvd p hh).resolve_left hp.ne_one ▸ hm)
    apply donor_successor_dvd h hab hq hcard hx (r:=d*p^e) _ (hdcop.mul_left (cop.pow_left e))
    exact dz ▸ Nat.mul_dvd_mul_left d hv
  have hsup (p : ℕ) (hp : p.Prime) (hv : p∣z) : p∈ps := by
    apply (mem_extractBases (P:=P) le_rfl).mpr
    by_cases hm : p∈Q
    · exact Finset.mem_union_left _ hm
    · have hpB := hallowed p hp hm 1 (by simpa using hv)
      exact Finset.mem_union_right _ (Nat.mem_primeFactors.mpr ⟨hp,
        (dvd_mul_left p d).trans (by simpa using hpB),hb⟩)
  have hprime (p : ℕ) (hm : p∈ps) : p.Prime :=
    (Finset.mem_union.mp ((mem_extractBases (P:=P) le_rfl).mp hm)).elim (fun h => (hq p h).1) Nat.prime_of_mem_primeFactors
  have hh := mem_smoothProducts (fun p v => decide (p∈Q ∨ d*v∣s.den)) ps hpz
    (show z≤hi/d from Nat.div_le_div_right (by omega)) hprime hsup
    (fun p hp e hv => decide_eq_true <| or_iff_not_imp_left.mpr (fun hn => hallowed p (hprime p hp) hn e hv))
  refine List.mem_filter.mpr ⟨List.mem_map.mpr ⟨z,hh,?_⟩,decide_eq_true ⟨hlo,hhi⟩⟩
  omega

#print axioms mem_smoothDonorHeads

def smoothChoices (B low hi d : ℕ) (Q : Finset ℕ) : List ℕ :=
  ((powersBelow Q hi).filter fun x => decide (low≤x)) ++ smoothDonorHeads B low hi d Q

theorem mem_smoothChoices {s : SearchState} {x low hi d : ℕ} {xs : List ℕ} {Q : Finset ℕ}
    (h : s.Fit (x::xs)) (hab : s.num.Coprime s.den) (ho : Odd s.num) (hb : 0<s.den)
    (hq : ∀q∈Q, q.Prime ∧ q∣s.num) (hcard : Q.card=xs.length)
    (hd : d = 2^(s.den.factorization 2 - ∑q∈Q,(q+1).factorization 2))
    (hlo : low≤x) (hhi : x<hi) : x∈smoothChoices s.den low hi d Q := by
  subst d
  apply List.mem_append.mpr
  by_cases hknown : x∈powersBelow Q hi
  · exact Or.inl (List.mem_filter.mpr ⟨hknown,decide_eq_true hlo⟩)
  · have hc' : Q.card+1=(x::xs).length := by simp [hcard]
    have hdiv := (single_donor h hab ho hb hq hc' (List.mem_cons_self ..) hhi).resolve_left hknown
    obtain ⟨p,e,hp,_,he,hh⟩ := h.powers x (List.mem_cons_self ..)
    have hpnot : p∉Q := fun hm => hknown (hh ▸ mem_powersBelow hm hp.two_le he (hh ▸ hhi))
    have hcop : p.Coprime (Q.prod id) := Nat.coprime_prod_right_iff.mpr fun q hm =>
      hp.coprime_iff_not_dvd.mpr fun hq' => hpnot (((hq q hm).1.eq_one_or_self_of_dvd p hq').resolve_left hp.ne_one ▸ hm)
    have h2 : (2:ℕ).Coprime (Q.prod id) := Nat.coprime_prod_right_iff.mpr fun q hm =>
      Nat.prime_two.coprime_iff_not_dvd.mpr fun hv => ho.not_two_dvd_nat (hv.trans (hq q hm).2)
    exact Or.inr (mem_smoothDonorHeads h hab hb.ne' hq hcard (hh ▸ hcop.pow_left e)
      (h2.pow_left _) hdiv hlo hhi)

example : (smoothDonorHeads 360 50 160 8 {7,13}).length = 4 := by decide +kernel
#print axioms mem_smoothChoices
end Erdos1052Ten
