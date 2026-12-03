import «erdos-1052-ten-smooth-donor»

/-! # Exact sizes of three individual donor lists from the hard search -/

namespace Erdos1052Ten
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000

example : (smoothDonorHeads 56952064 138569 216278 2 {11,79,65537}).length = 14 := by
  decide +kernel

example : (smoothDonorHeads 409997120 116709 233080 2 {17,23,61681}).length = 38 := by
  decide +kernel

example : (smoothDonorHeads 12959365120 6555065 9237089 64 {17,727,61681}).length = 9 := by
  decide +kernel

end Erdos1052Ten
