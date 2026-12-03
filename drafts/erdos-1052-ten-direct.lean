import «erdos-1052-ten-bridge»

/-! # Ordinary kernel checks of 340 ten-component binary exponents -/

namespace Erdos1052Ten.Direct
open Erdos1052Nine
set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

private def run (a : ℕ) := replay nineRules 10 (tenRoot a)

private def batch0 : List ℕ := [78, 90, 102, 105, 114, 126, 130, 132, 138, 144, 150, 153, 154, 162, 165, 168, 170, 174, 175, 180, 182, 186, 189, 190]
private theorem checked0 : batch0.all run = true := by decide +kernel

private def batch1 : List ℕ := [194, 195, 196, 198, 204, 210, 216, 220, 222, 225, 228, 230, 231, 234, 238, 243, 245, 246, 250, 252, 254, 255, 258, 260]
private theorem checked1 : batch1.all run = true := by decide +kernel

private def batch2 : List ℕ := [261, 266, 270, 273, 279, 280, 282, 285, 286, 291, 294, 297, 300, 306, 309, 310, 315, 322, 324, 325, 330, 333, 336, 338]
private theorem checked2 : batch2.all run = true := by decide +kernel

private def batch3 : List ℕ := [340, 342, 345, 350, 354, 357, 360, 366, 369, 370, 372, 374, 375, 378, 385, 390, 391, 392, 396, 399, 402, 405, 410, 414]
private theorem checked3 : batch3.all run = true := by decide +kernel

private def batch4 : List ℕ := [415, 418, 420, 423, 425, 426, 429, 430, 432, 434, 435, 438, 440, 441, 442, 444, 450, 455, 456, 459, 462, 465, 468, 470]
private theorem checked4 : batch4.all run = true := by decide +kernel

private def batch5 : List ℕ := [476, 480, 486, 490, 494, 495, 498, 500, 504, 505, 506, 510, 513, 518, 522, 525, 530, 534, 538, 539, 540, 546, 550, 554]
private theorem checked5 : batch5.all run = true := by decide +kernel

private def batch6 : List ℕ := [555, 558, 560, 561, 567, 570, 572, 574, 575, 578, 579, 581, 582, 583, 585, 586, 588, 590, 594, 595, 598, 600, 602, 603]
private theorem checked6 : batch6.all run = true := by decide +kernel

private def batch7 : List ℕ := [606, 609, 610, 612, 614, 615, 616, 618, 621, 623, 624, 627, 629, 630, 636, 637, 639, 642, 645, 646, 648, 650, 651, 654]
private theorem checked7 : batch7.all run = true := by decide +kernel

private def batch8 : List ℕ := [658, 660, 663, 665, 666, 670, 675, 676, 678, 680, 682, 684, 685, 686, 690, 693, 694, 696, 700, 702, 705, 710, 714, 715]
private theorem checked8 : batch8.all run = true := by decide +kernel

private def batch9 : List ℕ := [720, 723, 725, 726, 728, 729, 730, 735, 738, 741, 742, 747, 750, 754, 756, 759, 762, 765, 767, 770, 774, 775, 777, 780]
private theorem checked9 : batch9.all run = true := by decide +kernel

private def batch10 : List ℕ := [782, 783, 784, 785, 786, 792, 795, 798, 801, 804, 805, 806, 810, 814, 818, 819, 825, 826, 828, 834, 836, 837, 838, 840]
private theorem checked10 : batch10.all run = true := by decide +kernel

private def batch11 : List ℕ := [845, 846, 850, 854, 855, 858, 861, 864, 865, 867, 868, 870, 873, 874, 875, 882, 884, 885, 891, 895, 897, 900, 902, 903]
private theorem checked11 : batch11.all run = true := by decide +kernel

private def batch12 : List ℕ := [906, 910, 912, 913, 915, 918, 924, 925, 927, 930, 935, 936, 938, 940, 942, 945, 946, 950, 954, 957, 958, 960, 962, 965]
private theorem checked12 : batch12.all run = true := by decide +kernel

private def batch13 : List ℕ := [966, 968, 969, 970, 972, 975, 978, 980, 981, 982, 986, 987, 988, 990, 994, 999, 1000, 1001, 1002, 1005, 1008, 1010, 1014, 1015]
private theorem checked13 : batch13.all run = true := by decide +kernel

private def batch14 : List ℕ := [1017, 1020, 1022, 1023]
private theorem checked14 : batch14.all run = true := by decide +kernel

def exponents : List ℕ := batch0 ++ batch1 ++ batch2 ++ batch3 ++ batch4 ++ batch5 ++ batch6 ++ batch7 ++ batch8 ++ batch9 ++ batch10 ++ batch11 ++ batch12 ++ batch13 ++ batch14

theorem all_checked : exponents.all run = true := by
  simp only [exponents, List.all_append, Bool.true_and, checked0, checked1, checked2, checked3, checked4, checked5, checked6, checked7, checked8, checked9, checked10, checked11, checked12, checked13, checked14]

theorem exclude {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=10)
    (ha : n.factorization 2 ∈ exponents) : False :=
  ten_replay_excludes hn hc rfl (List.all_eq_true.mp all_checked _ ha)

#print axioms exclude

end Erdos1052Ten.Direct

