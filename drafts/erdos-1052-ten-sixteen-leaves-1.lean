import «erdos-1052-ten-cut»

/-! # Bounded kernel checks below selected ordered prefixes at binary exponent 16 -/

namespace Erdos1052Ten.Sixteen
open Erdos1052Nine
set_option maxHeartbeats 2000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048
set_option Elab.async false

def baseRules := narrowRules (fromRoot 16 (tenRootHints 16))

private def p0 : List ℕ := [3,5,7,13,67,1741]
private theorem checked0 : pathRun 16 baseRules p0=true := by decide +kernel

private def p1 : List ℕ := [3,5,7,13,67,2209]
private theorem checked1 : pathRun 16 baseRules p1=true := by decide +kernel

private def p2 : List ℕ := [3,5,7,13,79,361]
private theorem checked2 : pathRun 16 baseRules p2=true := by decide +kernel

def leafPaths1 : List (List ℕ) := [p0,p1,p2]

theorem dead1 : ∀ k∈leafPaths1.map (pathKey 16), k.Dead := keys_dead (r:=baseRules) (by
  simp [leafPaths1,checked0,checked1,checked2])

end Erdos1052Ten.Sixteen
