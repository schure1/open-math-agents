import «erdos-1052-ten-narrow-driver»

/-! # Independently checkable subtrees of a unitary-perfect search -/
namespace Erdos1052Ten
open Erdos1052Nine

structure CutKey where
  m : ℕ
  a : ℕ
  b : ℕ
  start : ℕ
  used : ℕ
  deriving DecidableEq

def cutKey (m : ℕ) (s : SearchState) : CutKey := ⟨m,s.num,s.den,s.start,s.used⟩

def CutKey.Dead (k : CutKey) : Prop :=
  ∀ l : List ℕ, l.length=k.m → Fits k.a k.b k.start k.used l → False

theorem keyDead_of_replay {r : SearchRules} {s : SearchState} {m : ℕ}
    (h : replay r m s=true) : (cutKey m s).Dead :=
  fun _ hlen hf => replay_sound h hlen hf

def cutRules (r : SearchRules) (keys : List CutKey) (hk : ∀ k∈keys, k.Dead) : SearchRules where
  candidates s m := if (cutKey m s)∈keys then some [] else r.candidates s m
  skip := r.skip
  covers := by
    intro s n x xs cs hh hlen hf
    split at hh
    · rename_i hm
      exact (hk _ hm _ (by simpa [cutKey,hlen]) hf).elim
    · exact r.covers hh hlen hf
  skip_sound := r.skip_sound

def pathState (a : ℕ) (path : List ℕ) : SearchState :=
  path.foldl SearchState.child (tenRoot a)

def pathKey (a : ℕ) (path : List ℕ) : CutKey := cutKey (10-path.length) (pathState a path)

def pathRun (a : ℕ) (r : SearchRules) (path : List ℕ) : Bool :=
  replay r (10-path.length) (pathState a path)

theorem keys_dead {a : ℕ} {r : SearchRules} {paths : List (List ℕ)}
    (h : paths.all (pathRun a r)=true) : ∀ k∈paths.map (pathKey a), k.Dead := by
  intro k hk
  obtain ⟨path,hmem,rfl⟩ := List.mem_map.mp hk
  exact keyDead_of_replay (List.all_eq_true.mp h path hmem)

theorem dead_append {u v : List CutKey} (hu : ∀ k∈u, k.Dead) (hv : ∀ k∈v, k.Dead) :
    ∀ k∈u++v, k.Dead := by
  intro k hk
  rcases List.mem_append.mp hk with h | h
  · exact hu k h
  · exact hv k h

end Erdos1052Ten
