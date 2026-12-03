import «erdos-1052-nine-replay»
import «erdos-1052-nine-cutoff»
import «erdos-1052-nine-forced-choices»
import «erdos-1052-nine-tail-guards»
import «erdos-1052-nine-head-power»
import «erdos-1052-nine-root-data»

/-! # A reflected charged-bound search with genuine arithmetic inputs -/

namespace Erdos1052Nine

def SearchState.active (s : SearchState) : Finset ℕ :=
  (s.hints.image Subtype.val).filter fun q => q ∣ s.num

theorem active_sound {s : SearchState} {q : ℕ} (hq : q∈s.active) :
    q.Prime ∧ q ∣ s.num := by
  obtain ⟨hin,hd⟩ := Finset.mem_filter.mp hq
  obtain ⟨p,_,rfl⟩ := Finset.mem_image.mp hin
  exact ⟨p.property,hd⟩

def halfGuess : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k+1, n => if n % 2 = 0 then halfGuess k (n/2) + 1 else 0

def skipHead (s : SearchState) (m x : ℕ) : Bool :=
  !decide (s.used.Coprime x) || !oddPowerHead x ||
    let v := halfGuess 1024 (x+1)
    decide (s.num % 2 = 1 ∧ s.den ≠ 0 ∧ 2^v ∣ x+1 ∧ ¬ 2^(v+(m-1)) ∣ s.den)

theorem skipHead_sound {s : SearchState} {n x : ℕ} {xs : List ℕ}
    (hskip : skipHead s (n+1) x = true) (hlen : xs.length=n) (hf : s.Fit (x::xs)) : False := by
  have hp := hf.oddPowerHead_of_mem (List.mem_cons_self ..)
  have hc := hf.unused x (List.mem_cons_self ..)
  have hdec : decide (s.used.Coprime x) = true := decide_eq_true hc
  simp only [skipHead, hdec, hp, Bool.not_true, Bool.false_or,
    Nat.add_sub_cancel, decide_eq_true_eq] at hskip
  obtain ⟨ho,hden,hpow,hno⟩ := hskip
  have hv := (Nat.prime_two.pow_dvd_iff_le_factorization (Nat.succ_ne_zero x)).mp hpow
  have hbud := hf.head_binary_le (Nat.odd_iff.mpr ho) hden
  change halfGuess 1024 (x+1) ≤ (x+1).factorization 2 at hv
  exact hno ((Nat.prime_two.pow_dvd_iff_le_factorization hden).mpr
    ((Nat.add_le_add_right hv n).trans (by simpa only [hlen] using hbud)))

def doubleUntil (f : ℕ → Bool) : ℕ → ℕ → ℕ
  | 0, x => x
  | k+1, x => if f x then doubleUntil f k (2*x) else x

def bisectUpper (f : ℕ → Bool) : ℕ → ℕ → ℕ → ℕ
  | 0, _, hi => hi
  | k+1, lo, hi =>
    if hi ≤ lo+1 then hi else
      let mid := (lo+hi)/2
      if f mid then bisectUpper f k mid hi else bisectUpper f k lo mid

def suggestedUpper (s : SearchState) (m low : ℕ) (Q : Finset ℕ) : ℕ :=
  let test := fun X => chargedOK s.num s.den m X Q
  if test low then bisectUpper test 24 low (doubleUntil test 24 (2*low)) else low

def cappedChoices (s : SearchState) (m low : ℕ) (Q : Finset ℕ) : Option (List ℕ) :=
  let hi := suggestedUpper s m low Q
  if chargedOK s.num s.den m hi Q then none else
    if Q.card=m then some ((powersBelow Q hi).filter (fun x => decide (low ≤ x)))
    else some (List.range' low (hi-low))

theorem cappedChoices_cover {s : SearchState} {m low x : ℕ} {xs cs : List ℕ} {Q : Finset ℕ}
    (hok : cappedChoices s m low Q = some cs) (hlen : (x::xs).length=m)
    (hf : s.Fit (x::xs)) (hc : s.num.Coprime s.den) (ho : Odd s.num) (hb : 0<s.den)
    (hq : ∀ q∈Q, q.Prime ∧ q∣s.num) (hxlow : low≤x) : x∈cs := by
  unfold cappedChoices at hok
  dsimp only at hok
  split at hok
  · contradiction
  · rename_i hneg
    let hi := suggestedUpper s m low Q
    have hxhi : x<hi := by
      by_contra! hge
      have hall : ∀ y∈x::xs, hi≤y := by
        intro y hy
        rcases List.mem_cons.mp hy with rfl | hy
        · exact hge
        · exact hge.trans ((List.pairwise_cons.mp hf.sorted).1 y hy).le
      have h := hf.chargedOK_of_lower hc ho hb Q hq hall
      exact hneg (by simpa only [hlen] using h)
    split at hok
    · rename_i full
      cases hok
      exact List.mem_filter.mpr ⟨hf.head_mem_powersBelow hc Q hq (full.trans hlen.symm) hxhi,
        decide_eq_true hxlow⟩
    · cases hok
      exact List.mem_range'_1.mpr ⟨hxlow,by omega⟩

def oddLower (s : SearchState) : ℕ :=
  let lo := max s.start (s.num/(s.den-s.num)+1)
  if lo % 2 = 0 then lo+1 else lo

theorem oddLower_le {s : SearchState} {x : ℕ} {xs : List ℕ} (h : s.Fit (x::xs))
    (ha : 0<s.num) (hn : xs≠[]) : oddLower s ≤ x := by
  have hg := h.head_gap ha hn
  have hl := h.lower x (List.mem_cons_self ..)
  have ho := Nat.odd_iff.mp (h.odd_of_mem (List.mem_cons_self ..))
  dsimp only [oddLower]
  split <;> omega

def singletonChoices (s : SearchState) : List ℕ :=
  let d := s.den-s.num
  let x := s.num/d
  if d ∣ s.num ∧ s.start≤x ∧ x%2=1 ∧ s.used.Coprime x then [x] else []

theorem singleton_cover {s : SearchState} {x : ℕ} (hf : s.Fit [x]) (ha : 0<s.num) :
    x ∈ singletonChoices s := by
  have he := hf.one_tail_value ha
  have hd := one_tail_dvd hf
  have hl := hf.lower x (by simp)
  have ho := Nat.odd_iff.mp (hf.odd_of_mem (by simp : x ∈ [x]))
  have hc := hf.unused x (by simp)
  dsimp only [singletonChoices]
  rw [← he, if_pos ⟨hd,hl,ho,hc⟩]
  simp

def candidateList (s : SearchState) (m : ℕ) : Option (List ℕ) :=
  if s.num%2≠1 ∨ s.den=0 ∨ ¬s.num.Coprime s.den then none else
  if ¬(s.num<s.den ∧ 2^m∣s.den ∧ s.num.Coprime s.used) then some [] else
  if m=1 then some (singletonChoices s) else
  let Q := s.active
  let q := Q.sup id
  if m=2 ∧ q∈Q ∧ pairPowerTest s.num s.den q s.start=false then some [] else
    cappedChoices s m (oddLower s) Q

theorem candidateList_cover {s : SearchState} {n x : ℕ} {xs cs : List ℕ}
    (hh : candidateList s (n+1) = some cs) (hlen : xs.length=n) (h : s.Fit (x::xs)) :
    x∈cs := by
  unfold candidateList at hh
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
          exact (forced_pair_rejects h ha gv.1 hp.1 hc hp.2 tp).elim
        · exact cappedChoices_cover hh hlen' h hc hodd (Nat.pos_of_ne_zero hb)
            (fun _ hq => active_sound hq) (oddLower_le h ha hne)

def nineRules : SearchRules := ⟨candidateList, skipHead, candidateList_cover, skipHead_sound⟩

def nineRoot (a : ℕ) : SearchState := ⟨2^a+1,2^(a+1),3,1,rootHints a⟩

theorem nine_replay_excludes {n a : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (ha : n.factorization 2 = a)
    (cert : replay nineRules 9 (nineRoot a) = true) : False := by
  obtain ⟨l,hlen,hl⟩ := actual_nine_fits hn hc
  rw [ha] at hl
  exact replay_sound cert hlen hl

#print axioms nine_replay_excludes

end Erdos1052Nine

