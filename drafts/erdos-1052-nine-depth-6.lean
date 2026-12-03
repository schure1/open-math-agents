import «erdos-1052-nine-driver»

/-! # Kernel evaluation of the 54 depth-6 nine-component roots -/

namespace Erdos1052Nine.Depth6

set_option maxRecDepth 100000
set_option maxHeartbeats 50000000

private def run (a : ℕ) : Bool := replay nineRules 9 (nineRoot a)

private def batch0 : List ℕ := [13, 17, 19, 24, 26, 34, 38, 40]
private theorem batch0_checked : batch0.all run = true := by decide +kernel

private def batch1 : List ℕ := [44, 48, 52, 56, 64, 68, 79, 92]
private theorem batch1_checked : batch1.all run = true := by decide +kernel

private def batch2 : List ℕ := [104, 124, 127, 128, 148, 152, 158, 164]
private theorem batch2_checked : batch2.all run = true := by decide +kernel

private def batch3 : List ℕ := [167, 176, 191, 199, 244, 256, 268, 269]
private theorem batch3_checked : batch3.all run = true := by decide +kernel

private def batch4 : List ℕ := [272, 276, 284, 302, 313, 316, 328, 347]
private theorem batch4_checked : batch4.all run = true := by decide +kernel

private def batch5 : List ℕ := [353, 368, 383, 398, 409, 428, 452, 457]
private theorem batch5_checked : batch5.all run = true := by decide +kernel

private def batch6 : List ℕ := [460, 478, 487, 491, 503, 508]
private theorem batch6_checked : batch6.all run = true := by decide +kernel

def exponents : List ℕ := batch0 ++ batch1 ++ batch2 ++ batch3 ++ batch4 ++ batch5 ++ batch6

theorem all_checked : exponents.all run = true := by
  simp only [exponents, List.all_append, Bool.true_and, batch0_checked, batch1_checked, batch2_checked, batch3_checked, batch4_checked, batch5_checked, batch6_checked]

theorem excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (ha : n.factorization 2 ∈ exponents) : False :=
  nine_replay_excludes hn hc rfl (List.all_eq_true.mp all_checked _ ha)

#print axioms excluded

end Erdos1052Nine.Depth6
