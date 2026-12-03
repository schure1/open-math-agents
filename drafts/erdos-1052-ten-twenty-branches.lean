import «erdos-1052-ten-cut»
import «erdos-1052-ten-smooth-driver»

/-! # Eight bounded subtrees below the ten-component binary exponent 20 -/

namespace Erdos1052Ten.Twenty
open Erdos1052Nine
set_option maxHeartbeats 2000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048
set_option Elab.async false

def baseRules := smoothRootRules 20

private def p0 : List ℕ := [3,5,7,13,67,1471]
private theorem checked0 : pathRun 20 baseRules p0=true := by decide +kernel

private def p1 : List ℕ := [3,5,7,13,67,1453]
private theorem checked1 : pathRun 20 baseRules p1=true := by decide +kernel

private def p2 : List ℕ := [3,5,7,13,67,1663]
private theorem checked2 : pathRun 20 baseRules p2=true := by decide +kernel

private def p3 : List ℕ := [3,5,7,13,67,1531]
private theorem checked3 : pathRun 20 baseRules p3=true := by decide +kernel

private def p4 : List ℕ := [3,5,7,13,67,1741]
private theorem checked4 : pathRun 20 baseRules p4=true := by decide +kernel

private def p5 : List ℕ := [3,5,7,13,67,2311]
private theorem checked5 : pathRun 20 baseRules p5=true := by decide +kernel

private def p6 : List ℕ := [3,5,7,13,67,2143]
private theorem checked6 : pathRun 20 baseRules p6=true := by decide +kernel

private def p7 : List ℕ := [3,5,7,13,67,2209]
private theorem checked7 : pathRun 20 baseRules p7=true := by decide +kernel

def leafPaths : List (List ℕ) := [p0,p1,p2,p3,p4,p5,p6,p7]

theorem leaves_dead : ∀ k∈leafPaths.map (pathKey 20), k.Dead := keys_dead (r:=baseRules) (by
  simp [leafPaths,checked0,checked1,checked2,checked3,checked4,checked5,checked6,checked7])

end Erdos1052Ten.Twenty
