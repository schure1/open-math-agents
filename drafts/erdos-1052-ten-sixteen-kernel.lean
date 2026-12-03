import «erdos-1052-ten-sixteen-leaves-6»

/-! # Combining independently verified branches for binary exponent 16 -/

namespace Erdos1052Ten.Sixteen
open Erdos1052Nine
set_option maxHeartbeats 2000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048
set_option Elab.async false

private def leaves := (leafPaths1.map (pathKey 16)) ++ (leafPaths2.map (pathKey 16)) ++ (leafPaths3.map (pathKey 16)) ++ (leafPaths4.map (pathKey 16)) ++ (leafPaths5.map (pathKey 16)) ++ (leafPaths6.map (pathKey 16))
private theorem leaves_dead : ∀ k∈leaves, k.Dead :=
  dead_append (dead_append (dead_append (dead_append (dead_append (dead1) dead2) dead3) dead4) dead5) dead6

private def layerOne : List (List ℕ) := [[3,5,7,13,67],[3,5,7,13,79]]
private def baseOne := cutRules smooth16 leaves leaves_dead
private theorem cut67 : pathRun 16 baseOne [3,5,7,13,67]=true := by decide +kernel
private theorem cut79 : pathRun 16 baseOne [3,5,7,13,79]=true := by decide +kernel
private theorem layerOne_dead : ∀ k∈layerOne.map (pathKey 16), k.Dead :=
  keys_dead (r:=baseOne) (by simp [layerOne,cut67,cut79])

private def previous := leaves ++ layerOne.map (pathKey 16)
private theorem previous_dead : ∀ k∈previous, k.Dead := dead_append leaves_dead layerOne_dead
private def layerTwo : List (List ℕ) := [[3,5,7,13]]
private def baseTwo := cutRules smooth16 previous previous_dead
private theorem cut13 : pathRun 16 baseTwo [3,5,7,13]=true := by decide +kernel
private theorem layerTwo_dead : ∀ k∈layerTwo.map (pathKey 16), k.Dead :=
  keys_dead (r:=baseTwo) (by simp [layerTwo,cut13])

private def baseRoot := cutRules smooth16 (previous ++ layerTwo.map (pathKey 16))
  (dead_append previous_dead layerTwo_dead)

private theorem root_check : pathRun 16 baseRoot []=true := by decide +kernel
theorem root_dead : (pathKey 16 []).Dead := keyDead_of_replay root_check

#print axioms root_dead

end Erdos1052Ten.Sixteen
