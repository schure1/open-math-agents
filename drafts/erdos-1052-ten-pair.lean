import «erdos-1052-nine-replay»

/-! # A two-slot divisibility test that also checks the recovered partner -/

namespace Erdos1052Ten
open Erdos1052Nine

theorem exact_partner {A B x y : ℕ} (ha : 0<A) (h : A*(x+1)*(y+1)=B*x*y) :
    0 < B*x-A*(x+1) ∧ A*(x+1)/(B*x-A*(x+1))=y := by
  have hh : B*x*y = A*(x+1)*y + A*(x+1) := by simpa [Nat.mul_add] using h.symm
  have hm : (B*x-A*(x+1))*y = A*(x+1) := by rw [Nat.sub_mul]; omega
  have hp : 0 < B*x-A*(x+1) := by
    by_contra! hz
    have hz' : B*x-A*(x+1)=0 := by omega
    rw [hz',zero_mul] at hm
    have hh' : 0<A*(x+1) := by positivity
    omega
  refine ⟨hp, ?_⟩
  exact (congrArg (·/(B*x-A*(x+1))) hm.symm).trans (Nat.mul_div_cancel_left y hp)

def pairTest (A B q low used : ℕ) : Bool :=
  (List.range (Nat.log q ((A+A*B)/(B-A))+1)).any fun e =>
    let x := q^e
    let t := A*(x+1)
    let d := B*x-t
    let y := t/d
    decide (low≤x ∧ 0<d ∧ d∣t ∧ low≤y ∧ x.Coprime y ∧ used.Coprime x ∧ used.Coprime y ∧ y%2=1)

theorem pairTest_witness {A B q x y e low used : ℕ} (ha : 0<A) (hd : A<B) (hq : 1<q)
    (h : A*(x+1)*(y+1)=B*x*y) (he : x=q^e) (hmin : low≤x ∧ low≤y)
    (hcop : x.Coprime y) (hu : used.Coprime x ∧ used.Coprime y) (ho : Odd y) :
    pairTest A B q low used=true := by
  obtain ⟨hpos,hval⟩ := exact_partner ha h
  have upper := (pair_numeric_bounds ha hd h).1
  subst x
  have hlog := Nat.le_log_of_pow_le hq upper
  apply List.any_eq_true.mpr
  refine ⟨e,List.mem_range.mpr (by omega),?_⟩
  dsimp only
  apply decide_eq_true
  rw [hval]
  exact ⟨hmin.1,hpos,pair_partner_divides h,hmin.2,hcop,hu.1,hu.2,Nat.odd_iff.mp ho⟩

theorem pairTest_of_fit {s : SearchState} {q x y : ℕ} (hf : s.Fit [x,y])
    (ha : 0<s.num) (hd : s.num<s.den) (hq : q.Prime) (hc : s.num.Coprime s.den)
    (hqa : q∣s.num) : pairTest s.num s.den q s.start s.used=true := by
  obtain ⟨p,e,hp,_,_,hx⟩ := hf.powers x (by simp)
  obtain ⟨r,f,hr,_,_,hy⟩ := hf.powers y (by simp)
  have hb : s.num*(x+1)*(y+1)=s.den*x*y := by simpa [Nat.mul_assoc] using hf.balance
  have hb' : s.num*(y+1)*(x+1)=s.den*y*x := by simpa [Nat.mul_right_comm] using hb
  have hcop : x.Coprime y := (List.pairwise_cons.mp hf.coprime).1 y (by simp)
  obtain h | h := forced_tail_prime hq hp hr hc hqa (show
    s.num*(p^e+1)*(r^f+1)=s.den*p^e*r^f by simpa only [←hx,←hy] using hb)
  · apply pairTest_witness ha hd hq.one_lt hb (h ▸ hx) _ hcop _
    · exact hf.odd_of_mem (by simp)
    · exact ⟨hf.lower _ (by simp),hf.lower _ (by simp)⟩
    · exact ⟨hf.unused _ (by simp),hf.unused _ (by simp)⟩
  · apply pairTest_witness ha hd hq.one_lt hb' (h ▸ hy) _ hcop.symm _
    · exact hf.odd_of_mem (by simp)
    · exact ⟨hf.lower _ (by simp),hf.lower _ (by simp)⟩
    · exact ⟨hf.unused _ (by simp),hf.unused _ (by simp)⟩

end Erdos1052Ten

