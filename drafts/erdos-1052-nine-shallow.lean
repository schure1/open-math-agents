import «erdos-1052-nine-cutoff»
import «erdos-1052-nine-root-data»
import «erdos-1052-nine-replay»
import «erdos-1052-nine-tail-guards»

/-! # Checked one-level root exclusions for the nine-component census -/

namespace Erdos1052Nine

def shallowQ (a A : ℕ) : Finset ℕ :=
  ((insert ⟨3, by decide⟩ (rootHints a)).filter (fun p => p.val ∣ A)).image Subtype.val

theorem shallowQ_spec (a A : ℕ) : ∀ q ∈ shallowQ a A, q.Prime ∧ q ∣ A := by
  intro q hq
  obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hq
  exact ⟨p.2,(Finset.mem_filter.mp hp).2⟩

def shallowReject (a m X : ℕ) (s : SearchState) : Bool :=
  decide (s.num.Coprime s.den ∧ Odd s.num ∧ 0<s.den) &&
    (decide (¬s.num.Coprime s.used) || !chargedOK s.num s.den m X (shallowQ a s.num))

theorem shallowReject_sound {a m X : ℕ} {s : SearchState} {l : List ℕ}
    (hc : shallowReject a m X s = true) (hl : l.length=m) (hne : l ≠ [])
    (hf : s.Fit l) (hw : ∀ x ∈ l, X≤x) : False := by
  obtain ⟨hguard,hrej⟩ := Bool.and_eq_true_iff.mp hc
  obtain ⟨hab,hodd,hpos⟩ := of_decide_eq_true hguard
  rcases Bool.or_eq_true_iff.mp hrej with bad | cut
  · exact (of_decide_eq_true bad) (hf.visit_guard hodd hpos.ne' hab hne).2.2
  · have ht := hf.chargedOK_of_lower hab hodd hpos (shallowQ a s.num) (shallowQ_spec a s.num) hw
    rw [hl] at ht
    simp [ht] at cut

structure ShallowRow where
  a : ℕ
  stop : ℕ

def ShallowRow.check (r : ShallowRow) : Bool :=
  let s : SearchState := ⟨2^r.a+1, 2^(r.a+1), 3, 1, ∅⟩
  shallowReject r.a 9 r.stop s &&
    (List.range' 3 (r.stop-3)).all (fun x =>
      decide (Even x) || shallowReject r.a 8 (x+2) (s.child x))

theorem ShallowRow.excludes (r : ShallowRow) (hc : r.check = true)
    {l : List ℕ} (hlen : l.length=9) (hf : Fits (2^r.a+1) (2^(r.a+1)) 3 1 l) : False := by
  cases l with
  | nil => simp at hlen
  | cons x xs =>
    let s : SearchState := ⟨2^r.a+1, 2^(r.a+1), 3, 1, ∅⟩
    change (shallowReject r.a 9 r.stop s && _) = true at hc
    obtain ⟨ht,hall⟩ := Bool.and_eq_true_iff.mp hc
    have hh : s.Fit (x::xs) := hf
    have hupper : x < r.stop := by
      by_contra! hn
      apply shallowReject_sound ht hlen (by simp) hh
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact hn
      · exact hn.trans ((List.pairwise_cons.mp hf.sorted).1 y hy).le
    have hlow := hf.lower x List.mem_cons_self
    have hm : x ∈ List.range' 3 (r.stop-3) := List.mem_range'_1.mpr ⟨hlow,by omega⟩
    have item := List.all_eq_true.mp hall x hm
    rcases Bool.or_eq_true_iff.mp item with even | rejected
    · have ho := hf.odd_of_mem List.mem_cons_self
      exact (Nat.not_even_iff_odd.mpr ho) (of_decide_eq_true even)
    · have child := fit_child hh
      have hlen' : xs.length=8 := by simpa using hlen
      apply shallowReject_sound rejected hlen' (by rintro rfl; simp at hlen') child
      exact child.lower

theorem actual_excluded_by_shallow_table (rows : List ShallowRow)
    (hrows : rows.all ShallowRow.check = true) {n : ℕ}
    (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=9)
    (hit : ∃ r ∈ rows, r.a = n.factorization 2) : False := by
  obtain ⟨r,hr,he⟩ := hit
  obtain ⟨l,hl,hf⟩ := actual_nine_fits hn hc
  rw [← he] at hf
  exact r.excludes (List.all_eq_true.mp hrows r hr) hl hf

end Erdos1052Nine
