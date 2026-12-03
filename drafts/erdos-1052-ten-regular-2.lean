import «erdos-1052-ten-strong-driver»

/-! # Kernel checks using the residual prime and the power floors -/

namespace Erdos1052Ten.Regular2
open Erdos1052Nine
set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

private def b0 : List ℕ := [13, 17, 22, 24]
private theorem hb0 : b0.all strongReplay = true := by decide +kernel

private def b1 : List ℕ := [31, 44, 48, 52]
private theorem hb1 : b1.all strongReplay = true := by decide +kernel

private def b2 : List ℕ := [56, 76, 79, 124]
private theorem hb2 : b2.all strongReplay = true := by decide +kernel

private def b3 : List ℕ := [136, 152, 158, 160]
private theorem hb3 : b3.all strongReplay = true := by decide +kernel

private def b4 : List ℕ := [167, 192, 212, 269]
private theorem hb4 : b4.all strongReplay = true := by decide +kernel

private def b5 : List ℕ := [274, 284, 292, 328]
private theorem hb5 : b5.all strongReplay = true := by decide +kernel

private def b6 : List ℕ := [332, 346, 353, 356]
private theorem hb6 : b6.all strongReplay = true := by decide +kernel

private def b7 : List ℕ := [422, 436, 457, 460]
private theorem hb7 : b7.all strongReplay = true := by decide +kernel

private def b8 : List ℕ := [503, 619, 632, 668]
private theorem hb8 : b8.all strongReplay = true := by decide +kernel

private def b9 : List ℕ := [704, 706, 724, 758]
private theorem hb9 : b9.all strongReplay = true := by decide +kernel

private def b10 : List ℕ := [772, 788, 811, 824]
private theorem hb10 : b10.all strongReplay = true := by decide +kernel

private def b11 : List ℕ := [857, 872, 908, 928]
private theorem hb11 : b11.all strongReplay = true := by decide +kernel

private def b12 : List ℕ := [944, 956, 976, 996]
private theorem hb12 : b12.all strongReplay = true := by decide +kernel

def exponents : List ℕ := b0 ++ b1 ++ b2 ++ b3 ++ b4 ++ b5 ++ b6 ++ b7 ++ b8 ++ b9 ++ b10 ++ b11 ++ b12
theorem checked : exponents.all strongReplay = true := by
  simp only [exponents, List.all_append, Bool.true_and, hb0, hb1, hb2, hb3, hb4, hb5, hb6, hb7, hb8, hb9, hb10, hb11, hb12]

theorem exclude {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=10)
    (ha : n.factorization 2 ∈ exponents) : False :=
  strong_excludes hn hc rfl (List.all_eq_true.mp checked _ ha)

#print axioms exclude

end Erdos1052Ten.Regular2

