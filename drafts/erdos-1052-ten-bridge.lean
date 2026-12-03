import «erdos-1052-nine-driver»
import «erdos-1052-ten-root-data»

/-! # Finite reduction for any fixed count of odd components and its ten-factor instance -/

namespace Erdos1052Ten
open Erdos1052Nine

theorem fixed_count_binary_range {n r : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card=r) (hr : 2 ≤ r) :
    r-1 ≤ n.factorization 2 ∧ n.factorization 2 < 2^r := by
  obtain ⟨l,hl,hf⟩ := actual_fits hn hc hr
  have hlin := oddBases_card_le_succ_binary hn
  have hsort := hf.sorted.imp (fun h => le_of_lt h)
  have hpos : ∀ x∈l, 0<x := fun x hx => lt_of_lt_of_le (by decide : 0<3) (hf.lower x hx)
  have hupper := Erdos1052Bound.list_binary_lt l hsort hpos hf.balance
  exact ⟨by omega, hl ▸ hupper⟩

theorem ten_binary_range {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=10) :
    9 ≤ n.factorization 2 ∧ n.factorization 2 ≤ 1023 := by
  have ⟨hlo,hhi⟩ := fixed_count_binary_range hn hc (by decide)
  exact ⟨hlo, by omega⟩

def tenRoot (a : ℕ) : SearchState := ⟨2^a+1,2^(a+1),3,1,tenRootHints a⟩

theorem ten_replay_excludes {n a : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hc : (oddBases n).card = 10) (ha : n.factorization 2 = a)
    (cert : replay nineRules 10 (tenRoot a) = true) : False := by
  obtain ⟨l,hlen,hf⟩ := actual_fits hn hc (by decide)
  rw [ha] at hf
  exact replay_sound cert hlen hf

#print axioms ten_binary_range
#print axioms ten_replay_excludes

end Erdos1052Ten

