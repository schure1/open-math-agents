import «erdos-1052-nine-driver»

/-! # Kernel evaluation of the 46 depth-2 nine-component roots -/

namespace Erdos1052Nine.Depth2

set_option maxRecDepth 100000
set_option maxHeartbeats 50000000

private def run (a : ℕ) : Bool := replay nineRules 9 (nineRoot a)

private def batch0 : List ℕ := [33, 45, 50, 57, 65, 66, 69, 70]
private theorem batch0_checked : batch0.all run = true := by decide +kernel

private def batch1 : List ℕ := [84, 87, 93, 97, 98, 113, 115, 119]
private theorem batch1_checked : batch1.all run = true := by decide +kernel

private def batch2 : List ℕ := [125, 156, 157, 173, 185, 211, 221, 236]
private theorem batch2_checked : batch2.all run = true := by decide +kernel

private def batch3 : List ℕ := [283, 299, 321, 327, 367, 371, 377, 380]
private theorem batch3_checked : batch3.all run = true := by decide +kernel

private def batch4 : List ℕ := [397, 406, 417, 437, 461, 473, 474, 475]
private theorem batch4_checked : batch4.all run = true := by decide +kernel

private def batch5 : List ℕ := [481, 485, 489, 492, 497, 501]
private theorem batch5_checked : batch5.all run = true := by decide +kernel

def exponents : List ℕ := batch0 ++ batch1 ++ batch2 ++ batch3 ++ batch4 ++ batch5

theorem all_checked : exponents.all run = true := by
  simp only [exponents, List.all_append, Bool.true_and, batch0_checked, batch1_checked, batch2_checked, batch3_checked, batch4_checked, batch5_checked]

theorem excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 9) (ha : n.factorization 2 ∈ exponents) : False :=
  nine_replay_excludes hn hc rfl (List.all_eq_true.mp all_checked _ ha)

#print axioms excluded

end Erdos1052Nine.Depth2
