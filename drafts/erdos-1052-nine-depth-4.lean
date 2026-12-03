import «erdos-1052-nine-driver»

/-! # Kernel evaluation of the 59 depth-4 nine-component roots -/

namespace Erdos1052Nine.Depth4

set_option maxRecDepth 100000
set_option maxHeartbeats 50000000

private def run (a : ℕ) : Bool := replay nineRules 9 (nineRoot a)

private def batch0 : List ℕ := [9, 10, 21, 25, 29, 30, 37, 41]
private theorem batch0_checked : batch0.all run = true := by decide +kernel

private def batch1 : List ℕ := [43, 46, 47, 49, 53, 61, 73, 74]
private theorem batch1_checked : batch1.all run = true := by decide +kernel

private def batch2 : List ℕ := [80, 86, 88, 101, 106, 107, 109, 139]
private theorem batch2_checked : batch2.all run = true := by decide +kernel

private def batch3 : List ℕ := [140, 151, 161, 169, 179, 188, 197, 205]
private theorem batch3_checked : batch3.all run = true := by decide +kernel

private def batch4 : List ℕ := [223, 227, 229, 239, 242, 251, 265, 277]
private theorem batch4_checked : batch4.all run = true := by decide +kernel

private def batch5 : List ℕ := [301, 311, 314, 334, 349, 361, 364, 373]
private theorem batch5_checked : batch5.all run = true := by decide +kernel

private def batch6 : List ℕ := [376, 379, 401, 419, 421, 433, 448, 463]
private theorem batch6_checked : batch6.all run = true := by decide +kernel

private def batch7 : List ℕ := [466, 482, 509]
private theorem batch7_checked : batch7.all run = true := by decide +kernel

def exponents : List ℕ := batch0 ++ batch1 ++ batch2 ++ batch3 ++ batch4 ++ batch5 ++ batch6 ++ batch7

theorem all_checked : exponents.all run = true := by
  simp only [exponents, List.all_append, Bool.true_and, batch0_checked, batch1_checked, batch2_checked, batch3_checked, batch4_checked, batch5_checked, batch6_checked, batch7_checked]

theorem excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (ha : n.factorization 2 ∈ exponents) : False :=
  nine_replay_excludes hn hc rfl (List.all_eq_true.mp all_checked _ ha)

#print axioms excluded

end Erdos1052Nine.Depth4
