import «erdos-1052-nine-driver»

/-! # Kernel evaluation of the 25 depth-5 nine-component roots -/

namespace Erdos1052Nine.Depth5

set_option maxRecDepth 100000
set_option maxHeartbeats 50000000

private def run (a : ℕ) : Bool := replay nineRules 9 (nineRoot a)

private def batch0 : List ℕ := [11, 15, 23, 31, 36, 42, 54, 58]
private theorem batch0_checked : batch0.all run = true := by decide +kernel

private def batch1 : List ℕ := [60, 76, 94, 96, 136, 146, 160, 172]
private theorem batch1_checked : batch1.all run = true := by decide +kernel

private def batch2 : List ℕ := [178, 184, 192, 212, 224, 298, 346, 358]
private theorem batch2_checked : batch2.all run = true := by decide +kernel

private def batch3 : List ℕ := [422]
private theorem batch3_checked : batch3.all run = true := by decide +kernel

def exponents : List ℕ := batch0 ++ batch1 ++ batch2 ++ batch3

theorem all_checked : exponents.all run = true := by
  simp only [exponents, List.all_append, Bool.true_and, batch0_checked, batch1_checked, batch2_checked, batch3_checked]

theorem excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (ha : n.factorization 2 ∈ exponents) : False :=
  nine_replay_excludes hn hc rfl (List.all_eq_true.mp all_checked _ ha)

#print axioms excluded

end Erdos1052Nine.Depth5
