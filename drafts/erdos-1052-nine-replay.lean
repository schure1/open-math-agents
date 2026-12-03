import «erdos-1052-nine-tail»
import «erdos-1052-nine-pair»

/-! # Recursive soundness of the finite nine-component searches

A certificate supplies a sound stopping test, a strict upper bound for the next
component, and an optional sound test for omitting a child. The recursion itself
enumerates the entire certified interval, so children omitted from a prefix
table cannot disappear silently.
-/

namespace Erdos1052Nine

structure SearchState where
  num : ℕ
  den : ℕ
  start : ℕ
  used : ℕ
  hints : Finset {p : ℕ // p.Prime} := ∅
  deriving DecidableEq

def SearchState.Fit (s : SearchState) (l : List ℕ) : Prop :=
  Fits s.num s.den s.start s.used l

/-- Previous seed factors still dividing the reduced numerator and all new
prime factors of the chosen component's successor are safe hints. -/
def SearchState.nextHints (s : SearchState) (x : ℕ) : Finset {p : ℕ // p.Prime} :=
  (s.hints.filter (fun p => p.val ∣ s.num)) ∪
    (x+1).primeFactors.attach.image (fun p => ⟨p.val, Nat.prime_of_mem_primeFactors p.property⟩)

def SearchState.child (s : SearchState) (x : ℕ) : SearchState :=
  let a := s.num*(x+1)
  let b := s.den*x
  let g := a.gcd b
  ⟨a/g, b/g, x+2, s.used*x, s.nextHints x⟩

theorem fit_child {s : SearchState} {x : ℕ} {xs : List ℕ} (h : s.Fit (x::xs)) :
    (s.child x).Fit xs := step_fits h

structure SearchRules where
  candidates : SearchState → ℕ → Option (List ℕ)
  skip : SearchState → ℕ → ℕ → Bool
  covers : ∀ {s n x xs cs}, candidates s (n+1) = some cs → xs.length=n →
    s.Fit (x::xs) → x ∈ cs
  skip_sound : ∀ {s n x xs}, skip s (n+1) x = true → xs.length=n →
    s.Fit (x::xs) → False

def replay (r : SearchRules) : ℕ → SearchState → Bool
  | 0, s => decide (s.num ≠ s.den)
  | n+1, s =>
    match r.candidates s (n+1) with
    | none => false
    | some cs => cs.all (fun x => r.skip s (n+1) x || replay r n (s.child x))

theorem replay_sound {r : SearchRules} {n : ℕ} {s : SearchState}
    (h : replay r n s = true) {l : List ℕ} (hlen : l.length=n) (hfit : s.Fit l) : False := by
  induction n generalizing l s with
  | zero =>
    have hl : l = [] := List.length_eq_zero_iff.mp hlen
    subst l
    exact (of_decide_eq_true h) (by simpa using hfit.balance)
  | succ n ih =>
    cases l with
    | nil => simp at hlen
    | cons x xs =>
      have hlen' : xs.length=n := by simpa using hlen
      unfold replay at h
      split at h
      · contradiction
      · rename_i cs hcs
        have hx := r.covers hcs hlen' hfit
        rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp h x hx) with hskip | child
        · exact r.skip_sound hskip hlen' hfit
        · exact ih child hlen' (fit_child hfit)

theorem one_tail_dvd {s : SearchState} {x : ℕ} (h : s.Fit [x]) :
    (s.den-s.num) ∣ s.num := by
  have hb : s.num*x+s.num=s.den*x := by simpa [Nat.mul_add] using h.balance
  refine ⟨x, ?_⟩
  rw [Nat.sub_mul]
  omega

theorem forced_pair_rejects {s : SearchState} {q x y : ℕ} (h : s.Fit [x,y])
    (ha : 0<s.num) (hd : s.num<s.den) (hp : q.Prime) (hc : s.num.Coprime s.den)
    (hq : q ∣ s.num) (ht : pairPowerTest s.num s.den q s.start = false) : False := by
  obtain ⟨p,e,hp',_,_,rfl⟩ := h.powers x (by simp)
  obtain ⟨r,f,hr,_,_,rfl⟩ := h.powers y (by simp)
  have hb : s.num*(p^e+1)*(r^f+1)=s.den*p^e*r^f := by
    simpa [Nat.mul_assoc] using h.balance
  have hwhich := forced_tail_prime hp hp' hr hc hq hb
  have hfit : (∃ i : ℕ, p^e=q^i) ∨ ∃ i : ℕ, r^f=q^i := by
    rcases hwhich with hh | hh
    · exact Or.inl ⟨e, hh ▸ rfl⟩
    · exact Or.inr ⟨f, hh ▸ rfl⟩
  have hmin : s.start ≤ p^e ∧ s.start ≤ r^f := ⟨h.lower _ (by simp),h.lower _ (by simp)⟩
  have := pairPowerTest_of_fit ha hd hp.one_lt hb hmin hfit
  simp [ht] at this

end Erdos1052Nine

