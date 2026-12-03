import «erdos-1052-ten-strong-driver»

/-! # Kernel checks using the residual prime and the power floors -/

namespace Erdos1052Ten.Regular3
open Erdos1052Nine
set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

private def b0 : List ℕ := [23, 34, 60, 64]
private theorem hb0 : b0.all strongReplay = true := by decide +kernel

private def b1 : List ℕ := [68, 92, 94, 96]
private theorem hb1 : b1.all strongReplay = true := by decide +kernel

private def b2 : List ℕ := [104, 116, 128, 146]
private theorem hb2 : b2.all strongReplay = true := by decide +kernel

private def b3 : List ℕ := [148, 164, 184, 191]
private theorem hb3 : b3.all strongReplay = true := by decide +kernel

private def b4 : List ℕ := [224, 248, 268, 313]
private theorem hb4 : b4.all strongReplay = true := by decide +kernel

private def b5 : List ℕ := [344, 358, 368, 383]
private theorem hb5 : b5.all strongReplay = true := by decide +kernel

private def b6 : List ℕ := [388, 398, 404, 428]
private theorem hb6 : b6.all strongReplay = true := by decide +kernel

private def b7 : List ℕ := [472, 487, 508, 556]
private theorem hb7 : b7.all strongReplay = true := by decide +kernel

private def b8 : List ℕ := [562, 584, 601, 640]
private theorem hb8 : b8.all strongReplay = true := by decide +kernel

private def b9 : List ℕ := [701, 716, 734, 746]
private theorem hb9 : b9.all strongReplay = true := by decide +kernel

private def b10 : List ℕ := [808, 827, 832, 835]
private theorem hb10 : b10.all strongReplay = true := by decide +kernel

private def b11 : List ℕ := [844, 848, 856, 886]
private theorem hb11 : b11.all strongReplay = true := by decide +kernel

private def b12 : List ℕ := [894, 932, 964, 1019]
private theorem hb12 : b12.all strongReplay = true := by decide +kernel

def exponents : List ℕ := b0 ++ b1 ++ b2 ++ b3 ++ b4 ++ b5 ++ b6 ++ b7 ++ b8 ++ b9 ++ b10 ++ b11 ++ b12
theorem checked : exponents.all strongReplay = true := by
  simp only [exponents, List.all_append, Bool.true_and, hb0, hb1, hb2, hb3, hb4, hb5, hb6, hb7, hb8, hb9, hb10, hb11, hb12]

theorem exclude {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=10)
    (ha : n.factorization 2 ∈ exponents) : False :=
  strong_excludes hn hc rfl (List.all_eq_true.mp checked _ ha)

#print axioms exclude

end Erdos1052Ten.Regular3

