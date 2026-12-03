import «erdos-1052-ten-remaining»
import «erdos-1052-ten-extra-strong»
import «erdos-1052-ten-hard-16»
import «erdos-1052-ten-hard-18»
import «erdos-1052-ten-hard-20»
import «erdos-1052-ten-hard-28»

/-! # No unitary perfect number has exactly ten distinct odd prime divisors -/

namespace Erdos1052Ten
open Erdos1052Nine
set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000

private theorem cover : remaining.all (fun a => decide
    (a∈[566,596,692,796,1004] ∨ a=16 ∨ a=18 ∨ a=20 ∨ a=28)) = true := by decide +kernel

theorem no_ten_odd_bases {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) : (oddBases n).card≠10 := by
  intro hc
  have hmem := binary_mem_remaining hn hc
  rcases of_decide_eq_true (List.all_eq_true.mp cover _ hmem) with h | h | h | h | h
  · exact extra_strong_slices_excluded hn hc h
  · exact actual_binary_ne_16 hn hc h
  · exact actual_binary_ne_18 hn hc h
  · exact actual_binary_ne_20 hn hc h
  · exact actual_binary_ne_28 hn hc h

#print axioms no_ten_odd_bases

end Erdos1052Ten
