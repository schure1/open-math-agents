import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic

/-! A sharp one-sided bound for a product of integer abundancy factors below two. -/

namespace Erdos1052Bound

private def ratio (D P G : ℕ) : ℚ :=
  (2*(G:ℚ)-1)*D / ((G:ℚ)*P)

private def nextRatio (x g : ℕ) : ℚ :=
  (x:ℚ)*(g+1) / ((g:ℚ)*(x+1))

private theorem bernoulli {x g : ℕ} (hx : 0 < x) (hg : 0 < g) :
    (x:ℚ)/g ≤ (nextRatio x g)^(x+1) := by
  have hq : 0 < nextRatio x g := by unfold nextRatio; positivity
  calc
    (x:ℚ)/g = 1 + (x+1:ℕ) * (nextRatio x g - 1) := by
      unfold nextRatio
      push_cast
      field_simp
      ring
    _ ≤ _ := one_add_mul_sub_le_pow (by linarith) _

private theorem step {D P G prev x : ℕ} (hD : 0 < D) (hP : 0 < P) (hG : 0 < G)
    (hx : 0 < x) (hprev : prev ≤ x) (hbelow : P*(x+1) < 2*(D*x))
    (hr : 1 ≤ ratio D P G) (hi : (D:ℚ)/G ≤ (ratio D P G)^(prev+1)) :
    1 ≤ ratio (D*x) (P*(x+1)) (2*G*G) ∧
    ((D*x:ℕ):ℚ)/(2*G*G:ℕ) ≤ (ratio (D*x) (P*(x+1)) (2*G*G))^(x+1) := by
  have hstep : ratio (D*x) (P*(x+1)) (2*G*G) = ratio D P G * nextRatio x (2*G) := by
    unfold ratio nextRatio
    push_cast
    field_simp
    ring
  have hs : ((D*x:ℕ):ℚ)/(2*G*G:ℕ) ≤ (ratio (D*x) (P*(x+1)) (2*G*G))^(x+1) := by
    rw [hstep, mul_pow]
    calc
      _ = ((D:ℚ)/G)*((x:ℚ)/(2*G:ℕ)) := by push_cast; ring
      _ ≤ _ := mul_le_mul (hi.trans (pow_le_pow_right₀ hr (by omega)))
        (bernoulli hx (by positivity)) (by positivity) (by positivity)
  refine ⟨?_,hs⟩
  by_contra! hbad
  have hpos : 0 ≤ ratio (D*x) (P*(x+1)) (2*G*G) := by
    rw [hstep]
    have hq : 0 < nextRatio x (2*G) := by unfold nextRatio; positivity
    positivity
  have hlt := hs.trans_lt (pow_lt_one₀ hpos hbad (by omega))
  have hrat : ((D*x:ℕ):ℚ) < ((2*G*G:ℕ):ℚ) := (div_lt_one (by positivity)).mp hlt
  have hnat : D*x < 2*G*G := by exact_mod_cast hrat
  let U := D*x
  let V := P*(x+1)
  let W := 2*G*G
  change ratio U V W < 1 at hbad
  have hW : 0 < W := by dsimp [W]; positivity
  have hV : 0 < V := by dsimp [V]; positivity
  unfold ratio at hbad
  have hbad' := (div_lt_one (by positivity)).mp hbad
  have hgap : V+1 ≤ 2*U := hbelow
  have hbound := Nat.mul_le_mul_right W hgap
  change U < W at hnat
  have hcast : ((V+1)*W:ℕ) ≤ (2*U)*W := hbound
  have hcast' : ((V:ℚ)+1)*W ≤ 2*U*W := by exact_mod_cast hcast
  have hl : (U:ℚ) < W := by exact_mod_cast hnat
  nlinarith

private def greedyDen : ℕ → ℕ → ℕ
  | 0, g => g
  | k+1, g => greedyDen k (2*g*g)

private theorem denom_le (l : List ℕ) : l.prod ≤ (l.map (· + 1)).prod := by
  induction l with
  | nil => simp
  | cons x xs ih => simpa using Nat.mul_le_mul (show x ≤ x+1 by omega) ih

private theorem process (l : List ℕ) (D P G prev : ℕ)
    (hD : 0 < D) (hP : 0 < P) (hG : 0 < G)
    (hr : 1 ≤ ratio D P G) (hi : (D:ℚ)/G ≤ (ratio D P G)^(prev+1))
    (hsort : l.Pairwise (· ≤ ·)) (hprev : ∀ x ∈ l, prev ≤ x) (hpos : ∀ x ∈ l, 0 < x)
    (hbelow : P*(l.map (·+1)).prod < 2*(D*l.prod)) :
    1 ≤ ratio (D*l.prod) (P*(l.map (·+1)).prod) (greedyDen l.length G) := by
  induction l generalizing D P G prev with
  | nil => simpa [greedyDen] using hr
  | cons x xs ih =>
    have hx : 0 < x := hpos x (by simp)
    obtain ⟨hs,hsort'⟩ := List.pairwise_cons.mp hsort
    have hfull : (P*(x+1))*(xs.map (·+1)).prod < 2*((D*x)*xs.prod) := by
      simpa [Nat.mul_assoc] using hbelow
    have htail : 0 < xs.prod := List.prod_pos (fun y hy => hpos y (by simp [hy]))
    have hsmall : P*(x+1) < 2*(D*x) := by
      by_contra! hn
      have hh := Nat.mul_le_mul hn (denom_le xs)
      exact (not_lt_of_ge (by simpa [Nat.mul_assoc] using hh)) hfull
    obtain ⟨h1,h2⟩ := step hD hP hG hx (hprev x (by simp)) hsmall hr hi
    have hnext := ih (D*x) (P*(x+1)) (2*G*G) x (by positivity) (by positivity)
      (by positivity) h1 h2 hsort' hs (fun y hy => hpos y (by simp [hy])) hfull
    simpa [greedyDen,Nat.mul_assoc] using hnext

private theorem bound_of_ratio {D P G z : ℚ} (hD : 0 < D) (hP : 0 < P)
    (hG : 0 < G) (hz : 0 ≤ z) (hr : 1 ≤ (2*G-1)*D/(G*P))
    (hbal : (z+1)*P=z*2*D) : z+1 ≤ 2*G := by
  apply le_of_mul_le_mul_right (a := D) _ hD
  have hq := (one_le_div (show 0 < G*P by positivity)).mp hr
  have hm := mul_le_mul_of_nonneg_left hq (show 0 ≤ z+1 by positivity)
  nlinarith [congrArg (fun v : ℚ => v*G) hbal]

private theorem double_greedy (k g : ℕ) :
    2 * greedyDen k g = (2*g)^(2^k) := by
  induction k generalizing g with
  | zero => simp [greedyDen]
  | succ k ih =>
    rw [greedyDen, ih, show 2*(2*g*g) = (2*g)^2 by ring, ← pow_mul,
      Nat.pow_succ, Nat.mul_comm 2 (2^k)]

theorem whole_component_cap {y : ℕ} (l : List ℕ) (horder : l.Pairwise (· ≤ ·))
    (hpos : ∀ x ∈ l, 0 < x)
    (hbal : (y+1)*(l.map (·+1)).prod = y*2*l.prod) : y+1 ≤ 2^(2^l.length) := by
  let P := (l.map (·+1)).prod
  let D := l.prod
  have hD : 0 < D := List.prod_pos hpos
  have hP : 0 < P := lt_of_lt_of_le hD (denom_le l)
  change (y+1)*P = y*2*D at hbal
  have hb : P < 2*D := by
    by_contra! h
    have := Nat.mul_le_mul_left y h
    nlinarith
  have hh := process l 1 1 1 0 (by decide) (by decide) (by decide) (by norm_num [ratio])
    (by norm_num [ratio]) horder (by simp) hpos (by simpa [P,D] using hb)
  simp only [one_mul] at hh
  change 1 ≤ ratio D P (greedyDen l.length 1) at hh
  unfold ratio at hh
  have hbalQ : ((y:ℚ)+1)*P = y*2*D := by exact_mod_cast hbal
  have hg := double_greedy l.length 1
  rw [Nat.mul_one] at hg
  have hG0 : 0 < greedyDen l.length 1 := by
    have : 0 < (2:ℕ)^(2^l.length) := by positivity
    omega
  have HG : (0:ℚ) < greedyDen l.length 1 := by exact_mod_cast hG0
  have Hp : (0:ℚ) < P := by exact_mod_cast hP
  have Hd : (0:ℚ) < D := by exact_mod_cast hD
  have ha : (y:ℚ) + 1 ≤ 2*(greedyDen l.length 1:ℚ) :=
    bound_of_ratio Hd Hp HG (by positivity) hh hbalQ
  have hgQ : 2*(greedyDen l.length 1:ℚ) = (2:ℚ)^(2^l.length) := by exact_mod_cast hg
  exact_mod_cast ha.trans_eq hgQ

theorem list_binary_lt {a : ℕ} (l : List ℕ) (horder : l.Pairwise (· ≤ ·))
    (hpos : ∀ x ∈ l, 0 < x)
    (hbal : (2^a+1)*(l.map (·+1)).prod = 2^(a+1)*l.prod) : a < 2^l.length := by
  rw [pow_succ] at hbal
  have h := whole_component_cap l horder hpos hbal
  exact (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp (by omega : 2^a < 2^(2^l.length))

theorem nine_list_binary_le {a : ℕ} (l : List ℕ) (horder : l.Pairwise (· ≤ ·))
    (hpos : ∀ x ∈ l, 0 < x) (hlen : l.length = 9)
    (hbal : (2^a+1)*(l.map (·+1)).prod = 2^(a+1)*l.prod) : a ≤ 511 := by
  have hh := list_binary_lt l horder hpos hbal
  rw [hlen] at hh
  omega

/-- Delete an arbitrary component, then bound it using the sorted remainder. -/
theorem residual_component_cap {A B y : ℕ} (l : List ℕ) (hA : 0<A) (hAB : A<B)
    (horder : l.Pairwise (·≤·)) (hpos : ∀ x∈l, 0<x)
    (hbal : A*(y+1)*(l.map (·+1)).prod = B*y*l.prod) :
    y+1 ≤ (2*B)^(2^l.length) := by
  let P := (l.map (·+1)).prod
  let D := l.prod
  have hB : 0<B := by omega
  have hD : 0<D := List.prod_pos hpos
  have hP : 0<P := hD.trans_le (denom_le l)
  change A*(y+1)*P = B*y*D at hbal
  have hbelow : (2*A)*P < 2*(B*D) := by
    by_contra! hh
    have hab : B*D ≤ A*P := by nlinarith only [hh]
    have hh' := Nat.mul_le_mul_left y hab
    nlinarith [Nat.mul_pos hA hP]
  have hratio : 1 ≤ ratio B (2*A) B := by
    unfold ratio
    push_cast
    have hBq : 0<(B:ℚ) := by exact_mod_cast hB
    have hAq : 0<(A:ℚ) := by exact_mod_cast hA
    have hgap : (A:ℚ)+1 ≤ B := by exact_mod_cast hAB
    apply (one_le_div (by positivity)).mpr
    nlinarith [mul_nonneg (show (0:ℚ)≤B-A-1 by linarith) hBq.le]
  have hi : (B:ℚ)/B ≤ (ratio B (2*A) B)^(0+1) := by
    rw [div_self (by exact_mod_cast hB.ne'), pow_one]
    exact hratio
  have hr := process l B (2*A) B 0 hB (by positivity) hB hratio hi horder
    (fun _ _ => by omega) hpos hbelow
  have hg : 0<greedyDen l.length B := by
    have h := double_greedy l.length B
    have hpow : 0<(2*B)^(2^l.length) := by positivity
    omega
  have heq : (y+1)*((2*A)*P) = y*2*(B*D) := by
    nlinarith [congrArg (fun z : ℕ => z*2) hbal]
  have cap : (y:ℚ)+1 ≤ 2*(greedyDen l.length B:ℚ) :=
    bound_of_ratio (D := (↑(B*D:ℕ):ℚ)) (P := (↑((2*A)*P:ℕ):ℚ))
      (by exact_mod_cast Nat.mul_pos hB hD) (by positivity) (by exact_mod_cast hg)
      (by positivity) hr (by exact_mod_cast heq)
  have capN : y+1 ≤ 2*greedyDen l.length B := by exact_mod_cast cap
  exact capN.trans_eq (double_greedy l.length B)

end Erdos1052Bound
