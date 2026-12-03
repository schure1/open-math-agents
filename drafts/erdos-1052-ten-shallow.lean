import «erdos-1052-ten-bridge»

/-! # Ordinary kernel checks of 509 ten-component binary exponents -/

namespace Erdos1052Ten.Shallow
open Erdos1052Nine
set_option maxHeartbeats 1000000000
set_option maxRecDepth 500000
set_option exponentiation.threshold 2048

private def run (a : ℕ) := replay nineRules 10 (tenRoot a)

private def batch0 : List ℕ := [9, 10, 11, 15, 21, 25, 27, 29, 30, 33, 35, 37, 39, 41, 43, 45, 46, 47, 49, 50, 51, 53, 55, 57]
private theorem checked0 : batch0.all run = true := by decide +kernel

private def batch1 : List ℕ := [59, 61, 62, 63, 65, 66, 67, 69, 70, 71, 72, 73, 74, 75, 77, 80, 81, 82, 83, 84, 85, 86, 87, 88]
private theorem checked1 : batch1.all run = true := by decide +kernel

private def batch2 : List ℕ := [89, 91, 93, 95, 97, 98, 99, 100, 101, 103, 106, 107, 108, 109, 110, 111, 112, 113, 115, 117, 118, 119, 120, 121]
private theorem checked2 : batch2.all run = true := by decide +kernel

private def batch3 : List ℕ := [122, 123, 125, 129, 131, 133, 134, 135, 137, 139, 140, 141, 142, 143, 145, 147, 149, 151, 155, 156, 157, 159, 161, 163]
private theorem checked3 : batch3.all run = true := by decide +kernel

private def batch4 : List ℕ := [166, 169, 171, 173, 177, 179, 181, 183, 185, 187, 188, 193, 197, 200, 201, 202, 203, 205, 206, 207, 208, 209, 211, 213]
private theorem checked4 : batch4.all run = true := by decide +kernel

private def batch5 : List ℕ := [214, 215, 217, 218, 219, 221, 223, 226, 227, 229, 232, 233, 235, 236, 237, 239, 240, 241, 242, 247, 249, 251, 253, 257]
private theorem checked5 : batch5.all run = true := by decide +kernel

private def batch6 : List ℕ := [259, 262, 263, 264, 265, 267, 271, 275, 277, 278, 281, 283, 287, 288, 289, 290, 293, 295, 299, 301, 303, 304, 305, 307]
private theorem checked6 : batch6.all run = true := by decide +kernel

private def batch7 : List ℕ := [308, 311, 312, 314, 317, 318, 319, 320, 321, 323, 326, 327, 329, 331, 334, 335, 337, 339, 341, 343, 348, 349, 351, 352]
private theorem checked7 : batch7.all run = true := by decide +kernel

private def batch8 : List ℕ := [355, 359, 361, 362, 363, 364, 365, 367, 371, 373, 376, 377, 379, 380, 381, 382, 386, 387, 389, 393, 394, 395, 397, 400]
private theorem checked8 : batch8.all run = true := by decide +kernel

private def batch9 : List ℕ := [401, 403, 406, 407, 408, 411, 412, 413, 416, 417, 419, 421, 427, 431, 433, 437, 439, 443, 445, 446, 447, 448, 449, 451]
private theorem checked9 : batch9.all run = true := by decide +kernel

private def batch10 : List ℕ := [453, 454, 458, 461, 463, 464, 466, 467, 469, 471, 473, 474, 475, 477, 479, 481, 482, 483, 484, 485, 489, 492, 493, 496]
private theorem checked10 : batch10.all run = true := by decide +kernel

private def batch11 : List ℕ := [497, 499, 501, 502, 507, 509, 511, 514, 515, 516, 517, 519, 520, 521, 523, 526, 527, 528, 529, 531, 532, 533, 535, 537]
private theorem checked11 : batch11.all run = true := by decide +kernel

private def batch12 : List ℕ := [541, 543, 544, 545, 547, 549, 551, 552, 553, 557, 559, 563, 564, 565, 569, 571, 573, 576, 577, 580, 587, 589, 591, 593]
private theorem checked12 : batch12.all run = true := by decide +kernel

private def batch13 : List ℕ := [597, 599, 604, 605, 607, 608, 611, 617, 620, 622, 625, 626, 628, 631, 633, 634, 635, 638, 641, 643, 644, 647, 649, 652]
private theorem checked13 : batch13.all run = true := by decide +kernel

private def batch14 : List ℕ := [653, 655, 656, 657, 659, 661, 662, 667, 669, 671, 672, 673, 674, 677, 679, 681, 683, 687, 688, 689, 691, 695, 697, 698]
private theorem checked14 : batch14.all run = true := by decide +kernel

private def batch15 : List ℕ := [699, 703, 707, 708, 709, 711, 712, 713, 717, 718, 719, 721, 722, 727, 731, 733, 736, 737, 743, 744, 745, 748, 749, 751]
private theorem checked15 : batch15.all run = true := by decide +kernel

private def batch16 : List ℕ := [753, 755, 757, 760, 761, 763, 766, 768, 769, 771, 773, 776, 778, 779, 781, 787, 789, 790, 791, 793, 794, 797, 799, 803]
private theorem checked16 : batch16.all run = true := by decide +kernel

private def batch17 : List ℕ := [807, 809, 812, 813, 815, 816, 817, 820, 821, 822, 823, 829, 830, 831, 833, 841, 842, 843, 847, 849, 851, 852, 853, 859]
private theorem checked17 : batch17.all run = true := by decide +kernel

private def batch18 : List ℕ := [860, 862, 863, 866, 869, 871, 876, 877, 878, 879, 880, 881, 883, 887, 888, 889, 890, 892, 893, 896, 898, 899, 901, 905]
private theorem checked18 : batch18.all run = true := by decide +kernel

private def batch19 : List ℕ := [907, 909, 911, 917, 919, 920, 921, 922, 923, 926, 929, 931, 933, 934, 937, 939, 941, 943, 947, 948, 949, 951, 952, 953]
private theorem checked19 : batch19.all run = true := by decide +kernel

private def batch20 : List ℕ := [955, 959, 961, 963, 967, 971, 973, 974, 977, 979, 983, 984, 985, 989, 991, 992, 993, 997, 998, 1003, 1006, 1007, 1009, 1011]
private theorem checked20 : batch20.all run = true := by decide +kernel

private def batch21 : List ℕ := [1012, 1013, 1016, 1018, 1021]
private theorem checked21 : batch21.all run = true := by decide +kernel

def exponents : List ℕ := batch0 ++ batch1 ++ batch2 ++ batch3 ++ batch4 ++ batch5 ++ batch6 ++ batch7 ++ batch8 ++ batch9 ++ batch10 ++ batch11 ++ batch12 ++ batch13 ++ batch14 ++ batch15 ++ batch16 ++ batch17 ++ batch18 ++ batch19 ++ batch20 ++ batch21

theorem all_checked : exponents.all run = true := by
  simp only [exponents, List.all_append, Bool.true_and, checked0, checked1, checked2, checked3, checked4, checked5, checked6, checked7, checked8, checked9, checked10, checked11, checked12, checked13, checked14, checked15, checked16, checked17, checked18, checked19, checked20, checked21]

theorem exclude {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hc : (oddBases n).card=10)
    (ha : n.factorization 2 ∈ exponents) : False :=
  ten_replay_excludes hn hc rfl (List.all_eq_true.mp all_checked _ ha)

#print axioms exclude

end Erdos1052Ten.Shallow

