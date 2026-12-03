import «erdos-1052-nine-shallow-coverage»
import «erdos-1052-nine-depth-5»
import «erdos-1052-nine-depth-6»
import «erdos-1052-nine-deep-kernel»
import «erdos-1052-nine-16-kernel»

/-! # No unitary perfect number has exactly nine distinct odd prime divisors

All numerical cases in this module are verified by ordinary kernel reduction.
-/

namespace Erdos1052Nine

private theorem final_cover : remainingAfterShallow.all (fun a =>
    decide (a∈Depth5.exponents ∨ a∈Depth6.exponents ∨ a∈Deep.exponents ∨ a=16)) = true := by
  decide +kernel

theorem no_nine_odd_bases {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) :
    (oddBases n).card ≠ 9 := by
  intro hc
  have hr := actual_mem_remainingAfterShallow hn hc
  rcases of_decide_eq_true (List.all_eq_true.mp final_cover _ hr) with h | h | h | h
  · exact Depth5.excluded hn hc h
  · exact Depth6.excluded hn hc h
  · exact Deep.excluded hn hc h
  · exact actual_binary_ne_sixteen hn hc h

#print axioms no_nine_odd_bases

end Erdos1052Nine

