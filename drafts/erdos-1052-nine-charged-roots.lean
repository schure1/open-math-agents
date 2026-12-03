import «erdos-1052-nine-cutoff»
import «erdos-1052-nine-prime-dictionary»

/-! # Executable root-level certificates from the verified charged cutoff -/

namespace Erdos1052Nine

structure ChargedRootRow where
  a : ℕ
  primes : List ℕ

def ChargedRootRow.check (r : ChargedRootRow) : Bool :=
  let A := 2^r.a+1
  let B := 2^(r.a+1)
  decide (A.Coprime B ∧ Odd A ∧ 0<B) &&
    r.primes.all (fun q => SeedPrimes.dictionary.test q && decide (q ∣ A)) &&
    !chargedOK A B 9 3 r.primes.toFinset

theorem ChargedRootRow.excludes (r : ChargedRootRow) (hc : r.check = true)
    {l : List ℕ} (hlen : l.length=9)
    (hf : Fits (2^r.a+1) (2^(r.a+1)) 3 1 l) : False := by
  simp only [ChargedRootRow.check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
    Bool.not_eq_true'] at hc
  have hq : ∀ q ∈ r.primes.toFinset, q.Prime ∧ q ∣ 2^r.a+1 := by
    intro q hq
    obtain ⟨hp,hd⟩ := hc.1.2 q (List.mem_toFinset.mp hq)
    exact ⟨SeedPrimes.PrimeTree.sound hp,hd⟩
  have hh := hf.chargedOK_of_lower hc.1.1.1 hc.1.1.2.1 hc.1.1.2.2 r.primes.toFinset hq hf.lower
  rw [hlen, hc.2] at hh
  contradiction

theorem actual_excluded_by_charged_table (rows : List ChargedRootRow)
    (hrows : rows.all ChargedRootRow.check = true) {n : ℕ}
    (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=9)
    (hit : ∃ r ∈ rows, r.a = n.factorization 2) : False := by
  obtain ⟨r,hr,he⟩ := hit
  obtain ⟨l,hl,hf⟩ := actual_nine_fits hn hc
  rw [← he] at hf
  exact r.excludes (List.all_eq_true.mp hrows r hr) hl hf

end Erdos1052Nine
