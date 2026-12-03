import «erdos-1052-ten-sixteen-leaves-1»
import «erdos-1052-ten-smooth-driver»

/-! # Bounded kernel checks below selected ordered prefixes at binary exponent 16 -/

namespace Erdos1052Ten.Sixteen
open Erdos1052Nine
set_option maxHeartbeats 2000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048
set_option Elab.async false

def smooth16 := smoothRootRules 16

private def p0 : List ℕ := [3,5,7,13,109,157]
private theorem checked0 : pathRun 16 smooth16 p0=true := by decide +kernel

private def p1 : List ℕ := [3,5,7,13,67,1783]
private theorem checked1 : pathRun 16 smooth16 p1=true := by decide +kernel

private def p2 : List ℕ := [3,5,7,13,67,2287]
private theorem checked2 : pathRun 16 smooth16 p2=true := by decide +kernel

private def p3 : List ℕ := [3,5,7,13,67,3019]
private theorem checked3 : pathRun 16 smooth16 p3=true := by decide +kernel

private def p4 : List ℕ := [3,5,7,13,67,2383]
private theorem checked4 : pathRun 16 smooth16 p4=true := by decide +kernel

def leafPaths2 : List (List ℕ) := [p0,p1,p2,p3,p4]

theorem dead2 : ∀ k∈leafPaths2.map (pathKey 16), k.Dead := keys_dead (r:=smooth16) (by
  simp [leafPaths2,checked0,checked1,checked2,checked3,checked4])

end Erdos1052Ten.Sixteen
