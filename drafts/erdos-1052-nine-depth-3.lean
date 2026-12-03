import «erdos-1052-nine-driver»

/-! # Kernel evaluation of the 78 depth-3 nine-component roots -/

namespace Erdos1052Nine.Depth3

set_option maxRecDepth 100000
set_option maxHeartbeats 50000000

private def run (a : ℕ) : Bool := replay nineRules 9 (nineRoot a)

private def batch0 : List ℕ := [8, 27, 35, 39, 55, 59, 62, 67]
private theorem batch0_checked : batch0.all run = true := by decide +kernel

private def batch1 : List ℕ := [71, 82, 85, 89, 95, 103, 121, 122]
private theorem batch1_checked : batch1.all run = true := by decide +kernel

private def batch2 : List ℕ := [131, 133, 137, 145, 149, 155, 163, 181]
private theorem batch2_checked : batch2.all run = true := by decide +kernel

private def batch3 : List ℕ := [183, 187, 202, 206, 209, 214, 215, 217]
private theorem batch3_checked : batch3.all run = true := by decide +kernel

private def batch4 : List ℕ := [218, 219, 226, 233, 235, 237, 241, 257]
private theorem batch4_checked : batch4.all run = true := by decide +kernel

private def batch5 : List ℕ := [259, 263, 271, 281, 293, 295, 303, 305]
private theorem batch5_checked : batch5.all run = true := by decide +kernel

private def batch6 : List ℕ := [307, 317, 323, 331, 335, 337, 343, 355]
private theorem batch6_checked : batch6.all run = true := by decide +kernel

private def batch7 : List ℕ := [359, 362, 365, 381, 382, 386, 389, 395]
private theorem batch7_checked : batch7.all run = true := by decide +kernel

private def batch8 : List ℕ := [400, 416, 427, 431, 439, 443, 446, 449]
private theorem batch8_checked : batch8.all run = true := by decide +kernel

private def batch9 : List ℕ := [454, 464, 467, 479, 496, 499]
private theorem batch9_checked : batch9.all run = true := by decide +kernel

def exponents : List ℕ := batch0 ++ batch1 ++ batch2 ++ batch3 ++ batch4 ++ batch5 ++ batch6 ++ batch7 ++ batch8 ++ batch9

theorem all_checked : exponents.all run = true := by
  simp only [exponents, List.all_append, Bool.true_and, batch0_checked, batch1_checked, batch2_checked, batch3_checked, batch4_checked, batch5_checked, batch6_checked, batch7_checked, batch8_checked, batch9_checked]

theorem excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (ha : n.factorization 2 ∈ exponents) : False :=
  nine_replay_excludes hn hc rfl (List.all_eq_true.mp all_checked _ ha)

#print axioms excluded

end Erdos1052Nine.Depth3
