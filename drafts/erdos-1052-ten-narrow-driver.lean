import «erdos-1052-ten-single-donor»
import «erdos-1052-ten-successor-support»

/-! # Ten-component replay with a single-donor congruence and successor support -/

namespace Erdos1052Ten
open Erdos1052Nine

def narrowCapped {a : ℕ} (c : Residue a) (s : SearchState) (m low : ℕ) (Q : Finset ℕ) : Option (List ℕ) :=
  let test := fun X => strongOK a c s.num s.den m X Q
  let hi := searchUpper test low
  if test hi then none else some (narrowChoices c s m low hi Q)

theorem narrowCapped_cover {a : ℕ} {c : Residue a} {s : SearchState} {m low x : ℕ}
    {xs cs : List ℕ} {Q : Finset ℕ} (hok : narrowCapped c s m low Q = some cs)
    (hlen : (x::xs).length=m) (hf : s.Fit (x::xs)) (hc : s.num.Coprime s.den)
    (ho : Odd s.num) (hb : 0<s.den) (hq : ∀q∈Q, q.Prime ∧ q∣s.num) (hxlow : low≤x) : x∈cs := by
  unfold narrowCapped at hok
  dsimp only at hok
  split at hok
  · contradiction
  · rename_i hreject
    cases hok
    apply mem_narrowChoices hf hlen hc ho hb hq hxlow
    by_contra! hge
    apply hreject
    rw [← hlen]
    apply strongOK_of_lower c hf hc ho hb Q hq
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · simpa only [hlen] using hge
    · simpa only [hlen] using hge.trans ((List.pairwise_cons.mp hf.sorted).1 y hy).le

def narrowCandidates {a : ℕ} (c : Residue a) (s : SearchState) (m : ℕ) : Option (List ℕ) :=
  if s.num%2≠1 ∨ s.den=0 ∨ ¬s.num.Coprime s.den then none else
  if ¬(s.num<s.den ∧ 2^m∣s.den ∧ s.num.Coprime s.used) then some [] else
  if m=1 then some (singletonChoices s) else
  let Q := s.active
  let q := Q.sup id
  if m=2 ∧ q∈Q ∧ pairTest s.num s.den q s.start s.used=false then some [] else
    narrowCapped c s m (oddLower s) Q

theorem narrowCandidates_cover {a : ℕ} {c : Residue a} {s : SearchState} {n x : ℕ} {xs cs : List ℕ}
    (hh : narrowCandidates c s (n+1) = some cs) (hlen : xs.length=n) (h : s.Fit (x::xs)) :
    x∈cs := by
  unfold narrowCandidates at hh
  split at hh
  · contradiction
  · rename_i hy
    push Not at hy
    obtain ⟨ho,hb,hc⟩ := hy
    have hodd := Nat.odd_iff.mpr ho
    have ha : 0<s.num := by omega
    have gv := h.visit_guard hodd hb hc (by simp)
    have hlen' : (x::xs).length=n+1 := by simp [hlen]
    have hv := (Nat.prime_two.pow_dvd_iff_le_factorization hb).mpr (hlen' ▸ gv.2.1)
    split at hh
    · rename_i bad
      exact (bad ⟨gv.1,hv,gv.2.2⟩).elim
    · split at hh
      · rename_i hn
        have hnil : xs=[] := List.length_eq_zero_iff.mp (by omega)
        subst xs
        cases hh
        exact singleton_cover h ha
      · rename_i hn
        have hne : xs≠[] := by rintro rfl; simp at hlen; omega
        dsimp only at hh
        split at hh
        · rename_i ab
          obtain ⟨m2,qq,tp⟩ := ab
          have hp := active_sound qq
          obtain ⟨y,rfl⟩ : ∃ y, xs=[y] := List.length_eq_one_iff.mp (by omega)
          have hh := pairTest_of_fit h ha gv.1 hp.1 hc hp.2
          simp [tp] at hh
        · exact narrowCapped_cover hh hlen' h hc hodd (Nat.pos_of_ne_zero hb)
            (fun _ hq => active_sound hq) (oddLower_le h ha hne)


def narrowRules {a : ℕ} (c : Residue a) : SearchRules :=
  ⟨narrowCandidates c,fun s m x => successorSkip s m x || skipHead s m x,
    narrowCandidates_cover,by
      intro s n x xs hh hlen hf
      rcases Bool.or_eq_true_iff.mp hh with h | h
      · exact successorSkip_sound h hlen hf
      · exact skipHead_sound h hlen hf⟩

def narrowWith (a : ℕ) (H : Finset {p : ℕ // p.Prime}) : Bool :=
  let s : SearchState := ⟨2^a+1,2^(a+1),3,1,H⟩
  replay (narrowRules (fromRoot a H)) 10 s

def narrowReplay (a : ℕ) := narrowWith a (tenRootHints a)

theorem narrow_excludes {n a : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card=10) (ha : n.factorization 2=a)
    {H : Finset {p : ℕ // p.Prime}} (h : narrowWith a H=true) : False := by
  obtain ⟨l,hlen,hf⟩ := actual_fits hn hc (by decide)
  rw [ha] at hf
  exact replay_sound h hlen hf

#print axioms narrow_excludes

end Erdos1052Ten

