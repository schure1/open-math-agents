import «erdos-1052-nine-tail»
import «erdos-1052-nine-prefix»

/-! # Exact stopping and head bounds for the reduced search -/

namespace Erdos1052Nine

private theorem incr_le (l : List ℕ) : l.prod ≤ (l.map (·+1)).prod := by
  induction l with
  | nil => simp
  | cons x xs ih => simpa using Nat.mul_le_mul (Nat.le_succ x) ih

private theorem incr_lt (l : List ℕ) (hl : l ≠ []) : l.prod < (l.map (·+1)).prod := by
  cases l with
  | nil => contradiction
  | cons x xs =>
    have hpos : 0 < (xs.map (·+1)).prod := List.prod_pos (by simp)
    exact (Nat.mul_le_mul_left x (incr_le xs)).trans_lt
      (Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self x) hpos)

private theorem lt_of_balance {A B : ℕ} {l : List ℕ} (ha : 0 < A) (hl : l ≠ [])
    (h : A*(l.map (·+1)).prod = B*l.prod) : A < B := by
  by_contra! hge
  have hle := Nat.mul_le_mul_right l.prod hge
  have hlt := Nat.mul_lt_mul_of_pos_left (incr_lt l hl) ha
  omega

theorem Fits.binary_account {A B start used : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hA : Odd A) (hB : B ≠ 0) :
    (l.map (fun x => (x+1).factorization 2)).sum = B.factorization 2 := by
  have hn : l.Nodup := h.sorted.imp (fun hh => ne_of_lt hh)
  have hbal : A * (∏ x ∈ l.toFinset, (x+1)) = B * l.toFinset.prod id := by
    simpa [List.prod_toFinset _ hn] using h.balance
  have hodd : ∀ x ∈ l.toFinset, Odd x := fun _ hx => h.odd_of_mem (List.mem_toFinset.mp hx)
  have hledger := prefix_binary_budget l.toFinset hA hB hodd hbal
  simpa [List.sum_toFinset _ hn] using hledger

private theorem length_le_binary_sum (l : List ℕ) (h : ∀ x ∈ l, Odd x) :
    l.length ≤ (l.map (fun x => (x+1).factorization 2)).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have htail := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    have ho := h x (List.mem_cons_self ..)
    have hx := Nat.prime_two.factorization_pos_of_dvd (Nat.succ_ne_zero x) ho.add_one.two_dvd
    change 0 < (x+1).factorization 2 at hx
    simpa only [List.length_cons, List.map_cons, List.sum_cons] using
      (show xs.length+1 ≤ (x+1).factorization 2 + (xs.map (fun z => (z+1).factorization 2)).sum by
        omega)

theorem Fits.visit_guard {A B start used : ℕ} {l : List ℕ}
    (h : Fits A B start used l) (hA : Odd A) (hB : B ≠ 0)
    (hab : A.Coprime B) (hl : l ≠ []) :
    A < B ∧ l.length ≤ B.factorization 2 ∧ A.Coprime used := by
  have hpos : 0 < A := by obtain ⟨k,hk⟩ := hA; omega
  refine ⟨lt_of_balance hpos hl h.balance, ?_, h.num_coprime_used hab⟩
  rw [← h.binary_account hA hB]
  exact length_le_binary_sum _ (fun _ hx => h.odd_of_mem hx)

theorem Fits.head_binary_le {A B start used x : ℕ} {xs : List ℕ}
    (h : Fits A B start used (x::xs)) (hA : Odd A) (hB : B ≠ 0) :
    (x+1).factorization 2 + xs.length ≤ B.factorization 2 := by
  have hsum := h.binary_account hA hB
  simp only [List.map_cons, List.sum_cons] at hsum
  have htail := length_le_binary_sum xs (fun z hz => h.odd_of_mem (List.mem_cons_of_mem _ hz))
  omega

theorem Fits.head_gap {A B start used x : ℕ} {xs : List ℕ}
    (h : Fits A B start used (x::xs)) (ha : 0 < A) (hne : xs ≠ []) :
    A/(B-A) < x := by
  have hbal : (A*(x+1))*(xs.map (·+1)).prod = (B*x)*xs.prod := by
    simpa only [List.map_cons, List.prod_cons, Nat.mul_assoc] using h.balance
  have hh := lt_of_balance (show 0 < A*(x+1) by positivity) hne hbal
  have hgap := lt_of_balance ha (show x::xs ≠ [] by simp) h.balance
  apply (Nat.div_lt_iff_lt_mul (by omega : 0 < B-A)).mpr
  rw [Nat.mul_sub]
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm A x, Nat.mul_comm B x] at hh
  omega

theorem Fits.one_tail_value {A B start used x : ℕ}
    (h : Fits A B start used [x]) (ha : 0 < A) : x = A/(B-A) := by
  have hgap := lt_of_balance ha (show [x] ≠ [] by simp) h.balance
  have hb : A*x+A = B*x := by simpa [Nat.mul_add] using h.balance
  have he : (B-A)*x = A := by rw [Nat.sub_mul]; omega
  calc x = ((B-A)*x)/(B-A) := (Nat.mul_div_cancel_left x (by omega : 0 < B-A)).symm
       _ = A/(B-A) := congrArg (·/(B-A)) he

#print axioms Fits.visit_guard
#print axioms Fits.head_binary_le
#print axioms Fits.head_gap
#print axioms Fits.one_tail_value

end Erdos1052Nine
