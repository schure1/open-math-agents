import «erdos-1052-ten-strong-driver»

/-! # Kernel checks using the residual prime and the power floors -/

namespace Erdos1052Ten.Regular1
open Erdos1052Nine
set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

private def b0 : List ℕ := [12, 14, 19, 26]
private theorem hb0 : b0.all strongReplay = true := by decide +kernel

private def b1 : List ℕ := [32, 36, 38, 40]
private theorem hb1 : b1.all strongReplay = true := by decide +kernel

private def b2 : List ℕ := [42, 54, 58, 127]
private theorem hb2 : b2.all strongReplay = true := by decide +kernel

private def b3 : List ℕ := [172, 176, 178, 199]
private theorem hb3 : b3.all strongReplay = true := by decide +kernel

private def b4 : List ℕ := [244, 272, 276, 296]
private theorem hb4 : b4.all strongReplay = true := by decide +kernel

private def b5 : List ℕ := [298, 302, 316, 347]
private theorem hb5 : b5.all strongReplay = true := by decide +kernel

private def b6 : List ℕ := [384, 409, 424, 452]
private theorem hb6 : b6.all strongReplay = true := by decide +kernel

private def b7 : List ℕ := [478, 488, 491, 524]
private theorem hb7 : b7.all strongReplay = true := by decide +kernel

private def b8 : List ℕ := [536, 542, 548, 568]
private theorem hb8 : b8.all strongReplay = true := by decide +kernel

private def b9 : List ℕ := [592, 613, 664, 732]
private theorem hb9 : b9.all strongReplay = true := by decide +kernel

private def b10 : List ℕ := [739, 740, 752, 764]
private theorem hb10 : b10.all strongReplay = true := by decide +kernel

private def b11 : List ℕ := [800, 802, 839, 904]
private theorem hb11 : b11.all strongReplay = true := by decide +kernel

private def b12 : List ℕ := [914, 916, 995]
private theorem hb12 : b12.all strongReplay = true := by decide +kernel

def exponents : List ℕ := b0 ++ b1 ++ b2 ++ b3 ++ b4 ++ b5 ++ b6 ++ b7 ++ b8 ++ b9 ++ b10 ++ b11 ++ b12
theorem checked : exponents.all strongReplay = true := by
  simp only [exponents, List.all_append, Bool.true_and, hb0, hb1, hb2, hb3, hb4, hb5, hb6, hb7, hb8, hb9, hb10, hb11, hb12]

theorem exclude {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=10)
    (ha : n.factorization 2 ∈ exponents) : False :=
  strong_excludes hn hc rfl (List.all_eq_true.mp checked _ ha)

#print axioms exclude

end Erdos1052Ten.Regular1

