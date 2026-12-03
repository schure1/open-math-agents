import «erdos-1052-ten-residual-bound»
import «erdos-1052-ten-bridge»

/-! # Ten-component driver with compulsory seed residues and named powers -/

namespace Erdos1052Ten
open Erdos1052Nine

def searchUpper (f : ℕ → Bool) (low : ℕ) :=
  if f low then bisectUpper f 48 low (doubleUntil f 48 (2*low)) else low

def choices (m low hi : ℕ) (Q : Finset ℕ) (res : Bool) : List ℕ :=
  let known := (powersBelow Q hi).filter fun x => decide (low≤x)
  if Q.card=m then known else
    if res && decide (Q.card+1=m) then
      known ++ List.range' (max low 10001) (hi-max low 10001)
    else List.range' low (hi-low)

theorem mem_choices {a : ℕ} {c : Residue a} {s : SearchState} {m low x hi : ℕ}
    {xs : List ℕ} {Q : Finset ℕ} (h : s.Fit (x::xs)) (hlen : (x::xs).length=m)
    (hab : s.num.Coprime s.den) (hq : ∀ q∈Q, q.Prime ∧ q∣s.num) (hlo : low≤x) (hhi : x<hi) :
    x∈choices m low hi Q (fresh a s.num c Q) := by
  unfold choices
  dsimp only
  split
  · rename_i full
    exact List.mem_filter.mpr ⟨h.head_mem_powersBelow hab Q hq (full.trans hlen.symm) hhi,decide_eq_true hlo⟩
  · split
    · rename_i filled
      obtain ⟨hnew,hf⟩ := Bool.and_eq_true_iff.mp filled
      have full := of_decide_eq_true hf
      obtain ⟨p,pp,pA,_,pnot,pmin⟩ := fresh_prime hnew
      have hsize : (insert p Q).card = (x::xs).length := by rw [Finset.card_insert_of_notMem pnot, full, hlen]
      have hq' : ∀ q∈insert p Q, q.Prime ∧ q∣s.num := by
        intro q hmem
        rcases Finset.mem_insert.mp hmem with rfl | hou
        · exact ⟨pp,pA⟩
        · exact hq q hou
      obtain ⟨q,hmem,e,he,hx⟩ := h.head_forced_of_full hab _ hq' hsize
      apply List.mem_append.mpr
      rcases Finset.mem_insert.mp hmem with rfl | hQ
      · have hstrong : 10001≤x := hx ▸ pmin.trans (Nat.le_self_pow he.ne' q)
        exact Or.inr (List.mem_range'_1.mpr ⟨max_le hlo hstrong,by omega⟩)
      · exact Or.inl (List.mem_filter.mpr ⟨hx ▸ mem_powersBelow hQ (hq q hQ).1.two_le he (hx ▸ hhi),
          decide_eq_true hlo⟩)
    · exact List.mem_range'_1.mpr ⟨hlo,by omega⟩

def capped {a : ℕ} (c : Residue a) (s : SearchState) (m low : ℕ) (Q : Finset ℕ) : Option (List ℕ) :=
  let test := fun X => strongOK a c s.num s.den m X Q
  let hi := searchUpper test low
  if test hi then none else some (choices m low hi Q (fresh a s.num c Q))

theorem capped_cover {a : ℕ} {c : Residue a} {s : SearchState} {m low x : ℕ}
    {xs cs : List ℕ} {Q : Finset ℕ} (hok : capped c s m low Q = some cs)
    (hlen : (x::xs).length=m) (hf : s.Fit (x::xs)) (hc : s.num.Coprime s.den)
    (ho : Odd s.num) (hb : 0<s.den) (hq : ∀q∈Q, q.Prime ∧ q∣s.num) (hxlow : low≤x) : x∈cs := by
  unfold capped at hok
  dsimp only at hok
  split at hok
  · contradiction
  · rename_i hreject
    cases hok
    apply mem_choices hf hlen hc hq hxlow
    by_contra! hge
    apply hreject
    rw [← hlen]
    apply strongOK_of_lower c hf hc ho hb Q hq
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · simpa only [hlen] using hge
    · simpa only [hlen] using hge.trans ((List.pairwise_cons.mp hf.sorted).1 y hy).le

def candidates {a : ℕ} (c : Residue a) (s : SearchState) (m : ℕ) : Option (List ℕ) :=
  if s.num%2≠1 ∨ s.den=0 ∨ ¬s.num.Coprime s.den then none else
  if ¬(s.num<s.den ∧ 2^m∣s.den ∧ s.num.Coprime s.used) then some [] else
  if m=1 then some (singletonChoices s) else
  let Q := s.active
  let q := Q.sup id
  if m=2 ∧ q∈Q ∧ pairPowerTest s.num s.den q s.start=false then some [] else
    capped c s m (oddLower s) Q

theorem candidates_cover {a : ℕ} {c : Residue a} {s : SearchState} {n x : ℕ} {xs cs : List ℕ}
    (hh : candidates c s (n+1) = some cs) (hlen : xs.length=n) (h : s.Fit (x::xs)) :
    x∈cs := by
  unfold candidates at hh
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
        · exact capped_cover hh hlen' h hc hodd (Nat.pos_of_ne_zero hb)
            (fun _ hq => active_sound hq) (oddLower_le h ha hne)


def strongRules {a : ℕ} (c : Residue a) : SearchRules :=
  ⟨candidates c,skipHead,candidates_cover,skipHead_sound⟩

def replayWith (a : ℕ) (H : Finset {p : ℕ // p.Prime}) : Bool :=
  let s : SearchState := ⟨2^a+1,2^(a+1),3,1,H⟩
  replay (strongRules (fromRoot a H)) 10 s

def strongReplay (a : ℕ) := replayWith a (tenRootHints a)

theorem strong_excludes {n a : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card=10) (ha : n.factorization 2=a)
    {H : Finset {p : ℕ // p.Prime}} (h : replayWith a H=true) : False := by
  obtain ⟨l,hlen,hf⟩ := actual_fits hn hc (by decide)
  rw [ha] at hf
  exact replay_sound h hlen hf

#print axioms strong_excludes

end Erdos1052Ten

