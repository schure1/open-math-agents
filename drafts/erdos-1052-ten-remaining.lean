import «erdos-1052-ten-direct»
import «erdos-1052-ten-shallow»
import «erdos-1052-ten-regular-1»
import «erdos-1052-ten-regular-2»
import «erdos-1052-ten-regular-3»
import «erdos-1052-ten-fermat-slices»

/-! # The nine binary exponents left by the first 1,006 kernel checks -/

namespace Erdos1052Ten
open Erdos1052Nine
set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000

def remaining : List ℕ := [16,18,20,28,566,596,692,796,1004]

private theorem cover : (List.range' 9 1015).all (fun a => decide
    (a∈Direct.exponents ∨ a∈Shallow.exponents ∨ a∈Regular1.exponents ∨ a∈Regular2.exponents ∨
      a∈Regular3.exponents ∨ a∈[256,512] ∨ a∈remaining)) = true := by decide +kernel

theorem binary_mem_remaining {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=10) :
    n.factorization 2∈remaining := by
  obtain ⟨hlo,hhi⟩ := ten_binary_range hn hc
  have hmem : n.factorization 2∈List.range' 9 1015 := List.mem_range'_1.mpr ⟨hlo,by omega⟩
  rcases of_decide_eq_true (List.all_eq_true.mp cover _ hmem) with h | h | h | h | h | h | h
  · exact (Direct.exclude hn hc h).elim
  · exact (Shallow.exclude hn hc h).elim
  · exact (Regular1.exclude hn hc h).elim
  · exact (Regular2.exclude hn hc h).elim
  · exact (Regular3.exclude hn hc h).elim
  · exact (fermat_slices_excluded hn hc h).elim
  · exact h

#print axioms binary_mem_remaining

end Erdos1052Ten
