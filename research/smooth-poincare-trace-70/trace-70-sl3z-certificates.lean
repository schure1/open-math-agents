import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

open scoped Matrix MatrixGroups

namespace Trace70

abbrev Mat3 := Matrix (Fin 3) (Fin 3) ℤ

def f (c n : ℤ) : ℤ := c * (c - 1) * (c - (n - 1)) - 1

def X (c d n : ℤ) : Mat3 :=
  !![0, -f c n / d, (c - 1) * (n - c - 1); 0, c, d; 1, 0, n - c]

def Pneg71 : SL(3, ℤ) :=
  ⟨!![-129, -11103, 4757; 1, 86, -37; -1, -81, 46], by rw [Matrix.det_fin_three]; decide +kernel⟩

def P70 : SL(3, ℤ) :=
  ⟨!![-67, -1660, -171; -9, -223, -23; 2, 46, -1], by rw [Matrix.det_fin_three]; decide +kernel⟩

theorem exceptional_det_one :
    (X 104 141 (-71)).det = 1 ∧ (X 119 211 (-71)).det = 1 ∧
    (X 37 155 70).det = 1 ∧ (X 110 189 70).det = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [Matrix.det_fin_three] <;> decide +kernel

theorem exceptional_neg71 :
    X 104 141 (-71) * (Pneg71 : Mat3) = (Pneg71 : Mat3) * X 119 211 (-71) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [X, f, Pneg71, Matrix.mul_apply, Fin.sum_univ_three] <;> decide +kernel

theorem exceptional_70 :
    X 37 155 70 * (P70 : Mat3) = (P70 : Mat3) * X 110 189 70 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [X, f, P70, Matrix.mul_apply, Fin.sum_univ_three] <;> decide +kernel

end Trace70
