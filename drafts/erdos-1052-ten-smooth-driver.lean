import «erdos-1052-ten-narrow-driver»
import «erdos-1052-ten-smooth-donor»

/-! # A divisor-based search when just one head has an unassigned prime base -/

namespace Erdos1052Ten
open Erdos1052Nine

def smoothCandidates {a : ℕ} (c : Residue a) (s : SearchState) (m : ℕ) :
    Option (List ℕ) :=
  let Q := s.active
  if 2 < m ∧ s.num%2=1 ∧ s.den≠0 ∧ s.num.Coprime s.den ∧
      s.num < s.den ∧ 2^m∣s.den ∧ s.num.Coprime s.used ∧ Q.card+1=m ∧
      binaryOrderChecked s.den=true ∧ ∀q∈Q,binaryOrderChecked (q+1)=true then
    let low := oddLower s
    let test := fun X => strongOK a c s.num s.den m X Q
    let hi := searchUpper test low
    if test hi then none else
      if hi≤low then some [] else
        let d := 2^(binaryOrderHint s.den-∑q∈Q,binaryOrderHint (q+1))
        if hi-low ≤ 64*d then some (narrowChoices c s m low hi Q)
        else some (smoothChoices s.den low hi d Q)
  else narrowCandidates c s m

theorem smoothCandidates_cover {a : ℕ} {c : Residue a} {s : SearchState} {n x : ℕ}
    {xs cs : List ℕ} (hh : smoothCandidates c s (n+1)=some cs)
    (hlen : xs.length=n) (h : s.Fit (x::xs)) : x∈cs := by
  unfold smoothCandidates at hh
  dsimp only at hh
  split at hh
  · rename_i ok
    obtain ⟨hm,ho,hb,hc,_,_,_,hcard,checked,checks⟩ := ok
    have hodd := Nat.odd_iff.mpr ho
    have ha : 0<s.num := by omega
    have hne : xs≠[] := by rintro rfl; simp at hlen; omega
    have hlo := oddLower_le h ha hne
    have hl : (x::xs).length=n+1 := by simp [hlen]
    let hi := searchUpper (fun X => strongOK a c s.num s.den (n+1) X s.active) (oddLower s)
    split at hh
    · contradiction
    · rename_i fail
      have hu : x<hi := by
        by_contra! hge
        apply fail
        rw [←hl]
        apply strongOK_of_lower c h hc hodd (Nat.pos_of_ne_zero hb) s.active (fun _ hq => active_sound hq)
        intro y hy
        rcases List.mem_cons.mp hy with rfl | hy
        · simpa only [hl] using hge
        · simpa only [hl] using hge.trans ((List.pairwise_cons.mp h.sorted).1 y hy).le
      split at hh
      · rename_i hempty
        change hi≤oddLower s at hempty
        omega
      · split at hh
        · cases hh
          exact mem_narrowChoices h hl hc hodd (Nat.pos_of_ne_zero hb) (fun _ hq => active_sound hq) hlo hu
        · cases hh
          apply mem_smoothChoices h hc hodd (Nat.pos_of_ne_zero hb) (fun _ hq => active_sound hq)
            (by omega) _ hlo hu
          have hsum := Finset.sum_congr (s₁:=s.active) rfl
            (fun q hq => binaryOrderHint_eq (Nat.succ_pos q) (checks q hq))
          rw [binaryOrderHint_eq (Nat.pos_of_ne_zero hb) checked,hsum]
  · exact narrowCandidates_cover hh hlen h

def smoothRules {a : ℕ} (c : Residue a) : SearchRules :=
  ⟨smoothCandidates c,(narrowRules c).skip,smoothCandidates_cover,(narrowRules c).skip_sound⟩

def smoothRootRules (a : ℕ) := smoothRules (fromRoot a (tenRootHints a))

#print axioms smoothCandidates_cover

end Erdos1052Ten
