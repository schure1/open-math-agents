import «erdos-1052-nine-extra-seeds»

/-! # Kernel evaluation of the remaining deep nine-component binary slices -/

namespace Erdos1052Nine.Deep

set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

def check (a : ℕ) := replay nineRules 9 (extraNineRoot a)

private theorem at32 : check 32 = true := by decide +kernel
private theorem at296 : check 296 = true := by decide +kernel
private theorem at292 : check 292 = true := by decide +kernel
private theorem at332 : check 332 = true := by decide +kernel
private theorem at356 : check 356 = true := by decide +kernel
private theorem at384 : check 384 = true := by decide +kernel
private theorem at404 : check 404 = true := by decide +kernel
private theorem at472 : check 472 = true := by decide +kernel
private theorem at488 : check 488 = true := by decide +kernel
private theorem at274 : check 274 = true := by decide +kernel
private theorem at388 : check 388 = true := by decide +kernel
private theorem at248 : check 248 = true := by decide +kernel
private theorem at436 : check 436 = true := by decide +kernel
private theorem at344 : check 344 = true := by decide +kernel
private theorem at424 : check 424 = true := by decide +kernel
private theorem at22 : check 22 = true := by decide +kernel
private theorem at14 : check 14 = true := by decide +kernel
private theorem at116 : check 116 = true := by decide +kernel
private theorem at12 : check 12 = true := by decide +kernel
private theorem at18 : check 18 = true := by decide +kernel
private theorem at28 : check 28 = true := by decide +kernel
private theorem at20 : check 20 = true := by decide +kernel

def exponents : List ℕ := [12, 14, 18, 20, 22, 28, 32, 116, 248, 274, 292, 296, 332, 344, 356, 384, 388, 404, 424, 436, 472, 488]

theorem checked : exponents.all check = true := by
  simp only [exponents, List.all_cons, List.all_nil, at12, at14, at18, at20, at22, at28, at32, at116, at248, at274, at292, at296, at332, at344, at356, at384, at388, at404, at424, at436, at472, at488, Bool.true_and]

theorem excluded {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=9)
    (h : n.factorization 2 ∈ exponents) : False :=
  extra_replay_excludes hn hc rfl (List.all_eq_true.mp checked _ h)

#print axioms excluded

end Erdos1052Nine.Deep

