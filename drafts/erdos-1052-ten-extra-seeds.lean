import «erdos-1052-m317-seed-prime»

/-! # Extra Pocklington-certified factors for ten odd components -/

namespace Erdos1052Nine
open PfA38771H3

set_option maxRecDepth 200000
set_option maxHeartbeats 20000000

private theorem extraTen2 : Nat.Prime 2 := by norm_num
private theorem extraTen3 : Nat.Prime 3 := by norm_num
private theorem extraTen5 : Nat.Prime 5 := by norm_num
private theorem extraTen7 : Nat.Prime 7 := by norm_num
private theorem extraTen11 : Nat.Prime 11 := by norm_num
private theorem extraTen13 : Nat.Prime 13 := by norm_num
private theorem extraTen17 : Nat.Prime 17 := by norm_num
private theorem extraTen19 : Nat.Prime 19 := by norm_num
private theorem extraTen23 : Nat.Prime 23 := by norm_num
private theorem extraTen29 : Nat.Prime 29 := by norm_num
private theorem extraTen31 : Nat.Prime 31 := by norm_num
private theorem extraTen37 : Nat.Prime 37 := by norm_num
private theorem extraTen41 : Nat.Prime 41 := by norm_num
private theorem extraTen43 : Nat.Prime 43 := by norm_num
private theorem extraTen47 : Nat.Prime 47 := by norm_num
private theorem extraTen53 : Nat.Prime 53 := by norm_num
private theorem extraTen59 : Nat.Prime 59 := by norm_num
private theorem extraTen61 : Nat.Prime 61 := by norm_num
private theorem extraTen67 : Nat.Prime 67 := by norm_num
private theorem extraTen71 : Nat.Prime 71 := by norm_num
private theorem extraTen73 : Nat.Prime 73 := by norm_num
private theorem extraTen79 : Nat.Prime 79 := by norm_num
private theorem extraTen83 : Nat.Prime 83 := by norm_num
private theorem extraTen89 : Nat.Prime 89 := by norm_num
private theorem extraTen97 : Nat.Prime 97 := by norm_num
private theorem extraTen101 : Nat.Prime 101 := by norm_num
private theorem extraTen103 : Nat.Prime 103 := by norm_num
private theorem extraTen107 : Nat.Prime 107 := by norm_num
private theorem extraTen109 : Nat.Prime 109 := by norm_num
private theorem extraTen113 : Nat.Prime 113 := by norm_num
private theorem extraTen127 : Nat.Prime 127 := by norm_num
private theorem extraTen131 : Nat.Prime 131 := by norm_num
private theorem extraTen137 : Nat.Prime 137 := by norm_num
private theorem extraTen139 : Nat.Prime 139 := by norm_num
private theorem extraTen149 : Nat.Prime 149 := by norm_num
private theorem extraTen151 : Nat.Prime 151 := by norm_num
private theorem extraTen167 : Nat.Prime 167 := by norm_num
private theorem extraTen173 : Nat.Prime 173 := by norm_num
private theorem extraTen179 : Nat.Prime 179 := by norm_num
private theorem extraTen181 : Nat.Prime 181 := by norm_num
private theorem extraTen191 : Nat.Prime 191 := by norm_num
private theorem extraTen193 : Nat.Prime 193 := by norm_num
private theorem extraTen199 : Nat.Prime 199 := by norm_num
private theorem extraTen211 : Nat.Prime 211 := by norm_num
private theorem extraTen223 : Nat.Prime 223 := by norm_num
private theorem extraTen229 : Nat.Prime 229 := by norm_num
private theorem extraTen233 : Nat.Prime 233 := by norm_num
private theorem extraTen241 : Nat.Prime 241 := by norm_num
private theorem extraTen251 : Nat.Prime 251 := by norm_num
private theorem extraTen257 : Nat.Prime 257 := by norm_num
private theorem extraTen269 : Nat.Prime 269 := by norm_num
private theorem extraTen271 : Nat.Prime 271 := by norm_num
private theorem extraTen277 : Nat.Prime 277 := by norm_num
private theorem extraTen283 : Nat.Prime 283 := by norm_num
private theorem extraTen293 : Nat.Prime 293 := by norm_num
private theorem extraTen307 : Nat.Prime 307 := by norm_num
private theorem extraTen313 : Nat.Prime 313 := by norm_num
private theorem extraTen331 : Nat.Prime 331 := by norm_num
private theorem extraTen347 : Nat.Prime 347 := by norm_num
private theorem extraTen367 : Nat.Prime 367 := by norm_num
private theorem extraTen373 : Nat.Prime 373 := by norm_num
private theorem extraTen383 : Nat.Prime 383 := by norm_num
private theorem extraTen397 : Nat.Prime 397 := by norm_num
private theorem extraTen409 : Nat.Prime 409 := by norm_num
private theorem extraTen419 : Nat.Prime 419 := by norm_num
private theorem extraTen421 : Nat.Prime 421 := by norm_num
private theorem extraTen431 : Nat.Prime 431 := by norm_num
private theorem extraTen433 : Nat.Prime 433 := by norm_num
private theorem extraTen443 : Nat.Prime 443 := by norm_num
private theorem extraTen457 : Nat.Prime 457 := by norm_num
private theorem extraTen479 : Nat.Prime 479 := by norm_num
private theorem extraTen487 : Nat.Prime 487 := by norm_num
private theorem extraTen503 : Nat.Prime 503 := by norm_num
private theorem extraTen509 : Nat.Prime 509 := by norm_num
private theorem extraTen521 : Nat.Prime 521 := by norm_num
private theorem extraTen523 : Nat.Prime 523 := by norm_num
private theorem extraTen577 : Nat.Prime 577 := by norm_num
private theorem extraTen593 : Nat.Prime 593 := by norm_num
private theorem extraTen607 : Nat.Prime 607 := by norm_num
private theorem extraTen631 : Nat.Prime 631 := by norm_num
private theorem extraTen641 : Nat.Prime 641 := by norm_num
private theorem extraTen647 : Nat.Prime 647 := by norm_num
private theorem extraTen653 : Nat.Prime 653 := by norm_num
private theorem extraTen673 : Nat.Prime 673 := by norm_num
private theorem extraTen683 : Nat.Prime 683 := by norm_num
private theorem extraTen727 : Nat.Prime 727 := by norm_num
private theorem extraTen743 : Nat.Prime 743 := by norm_num
private theorem extraTen787 : Nat.Prime 787 := by norm_num
private theorem extraTen809 : Nat.Prime 809 := by norm_num
private theorem extraTen811 : Nat.Prime 811 := by norm_num
private theorem extraTen821 : Nat.Prime 821 := by norm_num
private theorem extraTen829 : Nat.Prime 829 := by norm_num
private theorem extraTen839 : Nat.Prime 839 := by norm_num
private theorem extraTen887 : Nat.Prime 887 := by norm_num
private theorem extraTen929 : Nat.Prime 929 := by norm_num
private theorem extraTen947 : Nat.Prime 947 := by norm_num
private theorem extraTen953 : Nat.Prime 953 := by norm_num
private theorem extraTen971 : Nat.Prime 971 := by norm_num
private theorem extraTen1009 : Nat.Prime 1009 :=
  pock_of 1009 7 11 10 [(2, 4), (3, 2)]
    ⟨extraTen2, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen1019 : Nat.Prime 1019 :=
  pock_of 1019 2 2 10 [(509, 1)]
    ⟨extraTen509, trivial⟩ (by decide +kernel)
private theorem extraTen1039 : Nat.Prime 1039 :=
  pock_of 1039 6 2 11 [(173, 1)]
    ⟨extraTen173, trivial⟩ (by decide +kernel)
private theorem extraTen1049 : Nat.Prime 1049 :=
  pock_of 1049 8 2 11 [(131, 1)]
    ⟨extraTen131, trivial⟩ (by decide +kernel)
private theorem extraTen1063 : Nat.Prime 1063 :=
  pock_of 1063 18 2 11 [(59, 1)]
    ⟨extraTen59, trivial⟩ (by decide +kernel)
private theorem extraTen1069 : Nat.Prime 1069 :=
  pock_of 1069 12 2 11 [(89, 1)]
    ⟨extraTen89, trivial⟩ (by decide +kernel)
private theorem extraTen1087 : Nat.Prime 1087 :=
  pock_of 1087 6 2 11 [(181, 1)]
    ⟨extraTen181, trivial⟩ (by decide +kernel)
private theorem extraTen1109 : Nat.Prime 1109 :=
  pock_of 1109 4 2 11 [(277, 1)]
    ⟨extraTen277, trivial⟩ (by decide +kernel)
private theorem extraTen1123 : Nat.Prime 1123 :=
  pock_of 1123 6 2 11 [(17, 1), (11, 1)]
    ⟨extraTen17, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen1217 : Nat.Prime 1217 :=
  pock_of 1217 19 3 11 [(2, 6)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen1279 : Nat.Prime 1279 :=
  pock_of 1279 18 2 11 [(71, 1)]
    ⟨extraTen71, trivial⟩ (by decide +kernel)
private theorem extraTen1283 : Nat.Prime 1283 :=
  pock_of 1283 2 2 11 [(641, 1)]
    ⟨extraTen641, trivial⟩ (by decide +kernel)
private theorem extraTen1289 : Nat.Prime 1289 :=
  pock_of 1289 7 3 11 [(23, 1), (2, 3)]
    ⟨extraTen23, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen1297 : Nat.Prime 1297 :=
  pock_of 1297 16 2 11 [(3, 4)]
    ⟨extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen1303 : Nat.Prime 1303 :=
  pock_of 1303 6 2 11 [(31, 1), (7, 1)]
    ⟨extraTen31, extraTen7, trivial⟩ (by decide +kernel)
private theorem extraTen1307 : Nat.Prime 1307 :=
  pock_of 1307 2 2 11 [(653, 1)]
    ⟨extraTen653, trivial⟩ (by decide +kernel)
private theorem extraTen1381 : Nat.Prime 1381 :=
  pock_of 1381 12 2 11 [(23, 1), (5, 1)]
    ⟨extraTen23, extraTen5, trivial⟩ (by decide +kernel)
private theorem extraTen1423 : Nat.Prime 1423 :=
  pock_of 1423 18 2 11 [(79, 1)]
    ⟨extraTen79, trivial⟩ (by decide +kernel)
private theorem extraTen1429 : Nat.Prime 1429 :=
  pock_of 1429 12 3 11 [(17, 1), (7, 1)]
    ⟨extraTen17, extraTen7, trivial⟩ (by decide +kernel)
private theorem extraTen1447 : Nat.Prime 1447 :=
  pock_of 1447 6 2 11 [(241, 1)]
    ⟨extraTen241, trivial⟩ (by decide +kernel)
private theorem extraTen1481 : Nat.Prime 1481 :=
  pock_of 1481 5 3 11 [(37, 1), (2, 3)]
    ⟨extraTen37, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen1493 : Nat.Prime 1493 :=
  pock_of 1493 4 2 11 [(373, 1)]
    ⟨extraTen373, trivial⟩ (by decide +kernel)
private theorem extraTen1499 : Nat.Prime 1499 :=
  pock_of 1499 14 2 11 [(107, 1)]
    ⟨extraTen107, trivial⟩ (by decide +kernel)
private theorem extraTen1553 : Nat.Prime 1553 :=
  pock_of 1553 16 2 11 [(97, 1)]
    ⟨extraTen97, trivial⟩ (by decide +kernel)
private theorem extraTen1567 : Nat.Prime 1567 :=
  pock_of 1567 2 2 11 [(29, 1), (3, 3)]
    ⟨extraTen29, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen1597 : Nat.Prime 1597 :=
  pock_of 1597 12 2 11 [(19, 1), (7, 1)]
    ⟨extraTen19, extraTen7, trivial⟩ (by decide +kernel)
private theorem extraTen1627 : Nat.Prime 1627 :=
  pock_of 1627 6 2 11 [(271, 1)]
    ⟨extraTen271, trivial⟩ (by decide +kernel)
private theorem extraTen1733 : Nat.Prime 1733 :=
  pock_of 1733 4 2 11 [(433, 1)]
    ⟨extraTen433, trivial⟩ (by decide +kernel)
private theorem extraTen1753 : Nat.Prime 1753 :=
  pock_of 1753 24 2 11 [(73, 1)]
    ⟨extraTen73, trivial⟩ (by decide +kernel)
private theorem extraTen1801 : Nat.Prime 1801 :=
  pock_of 1801 8 3 11 [(5, 2), (3, 2)]
    ⟨extraTen5, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen1861 : Nat.Prime 1861 :=
  pock_of 1861 12 2 11 [(31, 1), (5, 1)]
    ⟨extraTen31, extraTen5, trivial⟩ (by decide +kernel)
private theorem extraTen1873 : Nat.Prime 1873 :=
  pock_of 1873 9 5 11 [(2, 4), (13, 1)]
    ⟨extraTen2, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen1907 : Nat.Prime 1907 :=
  pock_of 1907 2 2 11 [(953, 1)]
    ⟨extraTen953, trivial⟩ (by decide +kernel)
private theorem extraTen1931 : Nat.Prime 1931 :=
  pock_of 1931 10 2 11 [(193, 1)]
    ⟨extraTen193, trivial⟩ (by decide +kernel)
private theorem extraTen2039 : Nat.Prime 2039 :=
  pock_of 2039 2 2 11 [(1019, 1)]
    ⟨extraTen1019, trivial⟩ (by decide +kernel)
private theorem extraTen2141 : Nat.Prime 2141 :=
  pock_of 2141 20 2 12 [(107, 1)]
    ⟨extraTen107, trivial⟩ (by decide +kernel)
private theorem extraTen2273 : Nat.Prime 2273 :=
  pock_of 2273 32 2 12 [(71, 1)]
    ⟨extraTen71, trivial⟩ (by decide +kernel)
private theorem extraTen2309 : Nat.Prime 2309 :=
  pock_of 2309 4 2 12 [(577, 1)]
    ⟨extraTen577, trivial⟩ (by decide +kernel)
private theorem extraTen2311 : Nat.Prime 2311 :=
  pock_of 2311 30 2 12 [(11, 1), (7, 1)]
    ⟨extraTen11, extraTen7, trivial⟩ (by decide +kernel)
private theorem extraTen2383 : Nat.Prime 2383 :=
  pock_of 2383 6 2 12 [(397, 1)]
    ⟨extraTen397, trivial⟩ (by decide +kernel)
private theorem extraTen2399 : Nat.Prime 2399 :=
  pock_of 2399 22 2 12 [(109, 1)]
    ⟨extraTen109, trivial⟩ (by decide +kernel)
private theorem extraTen2503 : Nat.Prime 2503 :=
  pock_of 2503 18 2 12 [(139, 1)]
    ⟨extraTen139, trivial⟩ (by decide +kernel)
private theorem extraTen2543 : Nat.Prime 2543 :=
  pock_of 2543 2 2 12 [(41, 1), (31, 1)]
    ⟨extraTen41, extraTen31, trivial⟩ (by decide +kernel)
private theorem extraTen2551 : Nat.Prime 2551 :=
  pock_of 2551 6 2 12 [(5, 2), (17, 1)]
    ⟨extraTen5, extraTen17, trivial⟩ (by decide +kernel)
private theorem extraTen2621 : Nat.Prime 2621 :=
  pock_of 2621 20 2 12 [(131, 1)]
    ⟨extraTen131, trivial⟩ (by decide +kernel)
private theorem extraTen2657 : Nat.Prime 2657 :=
  pock_of 2657 32 2 12 [(83, 1)]
    ⟨extraTen83, trivial⟩ (by decide +kernel)
private theorem extraTen2687 : Nat.Prime 2687 :=
  pock_of 2687 34 2 12 [(79, 1)]
    ⟨extraTen79, trivial⟩ (by decide +kernel)
private theorem extraTen2689 : Nat.Prime 2689 :=
  pock_of 2689 21 13 12 [(2, 7)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen2719 : Nat.Prime 2719 :=
  pock_of 2719 18 2 12 [(151, 1)]
    ⟨extraTen151, trivial⟩ (by decide +kernel)
private theorem extraTen2777 : Nat.Prime 2777 :=
  pock_of 2777 8 2 12 [(347, 1)]
    ⟨extraTen347, trivial⟩ (by decide +kernel)
private theorem extraTen2887 : Nat.Prime 2887 :=
  pock_of 2887 6 2 12 [(37, 1), (13, 1)]
    ⟨extraTen37, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen3001 : Nat.Prime 3001 :=
  pock_of 3001 24 2 12 [(5, 3)]
    ⟨extraTen5, trivial⟩ (by decide +kernel)
private theorem extraTen3257 : Nat.Prime 3257 :=
  pock_of 3257 8 2 12 [(37, 1), (11, 1)]
    ⟨extraTen37, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen3299 : Nat.Prime 3299 :=
  pock_of 3299 34 2 12 [(97, 1)]
    ⟨extraTen97, trivial⟩ (by decide +kernel)
private theorem extraTen3469 : Nat.Prime 3469 :=
  pock_of 3469 12 2 12 [(17, 2)]
    ⟨extraTen17, trivial⟩ (by decide +kernel)
private theorem extraTen3581 : Nat.Prime 3581 :=
  pock_of 3581 20 2 12 [(179, 1)]
    ⟨extraTen179, trivial⟩ (by decide +kernel)
private theorem extraTen3643 : Nat.Prime 3643 :=
  pock_of 3643 6 2 12 [(607, 1)]
    ⟨extraTen607, trivial⟩ (by decide +kernel)
private theorem extraTen3919 : Nat.Prime 3919 :=
  pock_of 3919 6 2 12 [(653, 1)]
    ⟨extraTen653, trivial⟩ (by decide +kernel)
private theorem extraTen3943 : Nat.Prime 3943 :=
  pock_of 3943 54 2 12 [(73, 1)]
    ⟨extraTen73, trivial⟩ (by decide +kernel)
private theorem extraTen4091 : Nat.Prime 4091 :=
  pock_of 4091 10 2 12 [(409, 1)]
    ⟨extraTen409, trivial⟩ (by decide +kernel)
private theorem extraTen4099 : Nat.Prime 4099 :=
  pock_of 4099 6 2 13 [(683, 1)]
    ⟨extraTen683, trivial⟩ (by decide +kernel)
private theorem extraTen4211 : Nat.Prime 4211 :=
  pock_of 4211 10 2 13 [(421, 1)]
    ⟨extraTen421, trivial⟩ (by decide +kernel)
private theorem extraTen4283 : Nat.Prime 4283 :=
  pock_of 4283 2 2 13 [(2141, 1)]
    ⟨extraTen2141, trivial⟩ (by decide +kernel)
private theorem extraTen4349 : Nat.Prime 4349 :=
  pock_of 4349 4 2 13 [(1087, 1)]
    ⟨extraTen1087, trivial⟩ (by decide +kernel)
private theorem extraTen4889 : Nat.Prime 4889 :=
  pock_of 4889 8 2 13 [(47, 1), (13, 1)]
    ⟨extraTen47, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen5581 : Nat.Prime 5581 :=
  pock_of 5581 20 3 13 [(31, 1), (3, 2)]
    ⟨extraTen31, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen5657 : Nat.Prime 5657 :=
  pock_of 5657 56 2 13 [(101, 1)]
    ⟨extraTen101, trivial⟩ (by decide +kernel)
private theorem extraTen5791 : Nat.Prime 5791 :=
  pock_of 5791 30 2 13 [(193, 1)]
    ⟨extraTen193, trivial⟩ (by decide +kernel)
private theorem extraTen6329 : Nat.Prime 6329 :=
  pock_of 6329 56 2 13 [(113, 1)]
    ⟨extraTen113, trivial⟩ (by decide +kernel)
private theorem extraTen6451 : Nat.Prime 6451 :=
  pock_of 6451 6 2 13 [(43, 1), (5, 2)]
    ⟨extraTen43, extraTen5, trivial⟩ (by decide +kernel)
private theorem extraTen7043 : Nat.Prime 7043 :=
  pock_of 7043 14 2 13 [(503, 1)]
    ⟨extraTen503, trivial⟩ (by decide +kernel)
private theorem extraTen7333 : Nat.Prime 7333 :=
  pock_of 7333 12 2 13 [(47, 1), (13, 1)]
    ⟨extraTen47, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen7393 : Nat.Prime 7393 :=
  pock_of 7393 21 5 13 [(2, 5), (11, 1)]
    ⟨extraTen2, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen7583 : Nat.Prime 7583 :=
  pock_of 7583 34 2 13 [(223, 1)]
    ⟨extraTen223, trivial⟩ (by decide +kernel)
private theorem extraTen7669 : Nat.Prime 7669 :=
  pock_of 7669 4 2 13 [(71, 1), (3, 3)]
    ⟨extraTen71, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen7673 : Nat.Prime 7673 :=
  pock_of 7673 56 2 13 [(137, 1)]
    ⟨extraTen137, trivial⟩ (by decide +kernel)
private theorem extraTen7789 : Nat.Prime 7789 :=
  pock_of 7789 12 2 13 [(59, 1), (11, 1)]
    ⟨extraTen59, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen7937 : Nat.Prime 7937 :=
  pock_of 7937 31 3 13 [(2, 8)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen8423 : Nat.Prime 8423 :=
  pock_of 8423 2 2 14 [(4211, 1)]
    ⟨extraTen4211, trivial⟩ (by decide +kernel)
private theorem extraTen8699 : Nat.Prime 8699 :=
  pock_of 8699 2 2 14 [(4349, 1)]
    ⟨extraTen4349, trivial⟩ (by decide +kernel)
private theorem extraTen9043 : Nat.Prime 9043 :=
  pock_of 9043 66 2 14 [(137, 1)]
    ⟨extraTen137, trivial⟩ (by decide +kernel)
private theorem extraTen9109 : Nat.Prime 9109 :=
  pock_of 9109 36 2 14 [(23, 1), (11, 1)]
    ⟨extraTen23, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen9157 : Nat.Prime 9157 :=
  pock_of 9157 84 2 14 [(109, 1)]
    ⟨extraTen109, trivial⟩ (by decide +kernel)
private theorem extraTen9181 : Nat.Prime 9181 :=
  pock_of 9181 20 2 14 [(3, 3), (17, 1)]
    ⟨extraTen3, extraTen17, trivial⟩ (by decide +kernel)
private theorem extraTen9391 : Nat.Prime 9391 :=
  pock_of 9391 30 2 14 [(313, 1)]
    ⟨extraTen313, trivial⟩ (by decide +kernel)
private theorem extraTen9631 : Nat.Prime 9631 :=
  pock_of 9631 90 2 14 [(107, 1)]
    ⟨extraTen107, trivial⟩ (by decide +kernel)
private theorem extraTen9733 : Nat.Prime 9733 :=
  pock_of 9733 12 2 14 [(811, 1)]
    ⟨extraTen811, trivial⟩ (by decide +kernel)
private theorem extraTen9811 : Nat.Prime 9811 :=
  pock_of 9811 90 2 14 [(109, 1)]
    ⟨extraTen109, trivial⟩ (by decide +kernel)
private theorem extraTen10973 : Nat.Prime 10973 :=
  pock_of 10973 52 2 14 [(211, 1)]
    ⟨extraTen211, trivial⟩ (by decide +kernel)
private theorem extraTen11093 : Nat.Prime 11093 :=
  pock_of 11093 4 2 14 [(59, 1), (47, 1)]
    ⟨extraTen59, extraTen47, trivial⟩ (by decide +kernel)
private theorem extraTen11299 : Nat.Prime 11299 :=
  pock_of 11299 42 2 14 [(269, 1)]
    ⟨extraTen269, trivial⟩ (by decide +kernel)
private theorem extraTen11443 : Nat.Prime 11443 :=
  pock_of 11443 6 2 14 [(1907, 1)]
    ⟨extraTen1907, trivial⟩ (by decide +kernel)
private theorem extraTen11527 : Nat.Prime 11527 :=
  pock_of 11527 102 2 14 [(113, 1)]
    ⟨extraTen113, trivial⟩ (by decide +kernel)
private theorem extraTen11743 : Nat.Prime 11743 :=
  pock_of 11743 6 2 14 [(103, 1), (19, 1)]
    ⟨extraTen103, extraTen19, trivial⟩ (by decide +kernel)
private theorem extraTen12277 : Nat.Prime 12277 :=
  pock_of 12277 36 2 14 [(31, 1), (11, 1)]
    ⟨extraTen31, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen12401 : Nat.Prime 12401 :=
  pock_of 12401 16 2 14 [(31, 1), (5, 2)]
    ⟨extraTen31, extraTen5, trivial⟩ (by decide +kernel)
private theorem extraTen12659 : Nat.Prime 12659 :=
  pock_of 12659 2 2 14 [(6329, 1)]
    ⟨extraTen6329, trivial⟩ (by decide +kernel)
private theorem extraTen12697 : Nat.Prime 12697 :=
  pock_of 12697 24 2 14 [(23, 2)]
    ⟨extraTen23, trivial⟩ (by decide +kernel)
private theorem extraTen12829 : Nat.Prime 12829 :=
  pock_of 12829 12 2 14 [(1069, 1)]
    ⟨extraTen1069, trivial⟩ (by decide +kernel)
private theorem extraTen12923 : Nat.Prime 12923 :=
  pock_of 12923 14 2 14 [(71, 1), (13, 1)]
    ⟨extraTen71, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen12941 : Nat.Prime 12941 :=
  pock_of 12941 20 2 14 [(647, 1)]
    ⟨extraTen647, trivial⟩ (by decide +kernel)
private theorem extraTen12973 : Nat.Prime 12973 :=
  pock_of 12973 12 2 14 [(47, 1), (23, 1)]
    ⟨extraTen47, extraTen23, trivial⟩ (by decide +kernel)
private theorem extraTen13099 : Nat.Prime 13099 :=
  pock_of 13099 6 3 14 [(59, 1), (37, 1)]
    ⟨extraTen59, extraTen37, trivial⟩ (by decide +kernel)
private theorem extraTen14087 : Nat.Prime 14087 :=
  pock_of 14087 2 2 14 [(7043, 1)]
    ⟨extraTen7043, trivial⟩ (by decide +kernel)
private theorem extraTen15259 : Nat.Prime 15259 :=
  pock_of 15259 6 2 14 [(2543, 1)]
    ⟨extraTen2543, trivial⟩ (by decide +kernel)
private theorem extraTen15271 : Nat.Prime 15271 :=
  pock_of 15271 30 2 14 [(509, 1)]
    ⟨extraTen509, trivial⟩ (by decide +kernel)
private theorem extraTen15569 : Nat.Prime 15569 :=
  pock_of 15569 112 2 14 [(139, 1)]
    ⟨extraTen139, trivial⟩ (by decide +kernel)
private theorem extraTen15661 : Nat.Prime 15661 :=
  pock_of 15661 20 2 14 [(29, 1), (3, 3)]
    ⟨extraTen29, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen15727 : Nat.Prime 15727 :=
  pock_of 15727 6 2 14 [(2621, 1)]
    ⟨extraTen2621, trivial⟩ (by decide +kernel)
private theorem extraTen15739 : Nat.Prime 15739 :=
  pock_of 15739 6 2 14 [(61, 1), (43, 1)]
    ⟨extraTen61, extraTen43, trivial⟩ (by decide +kernel)
private theorem extraTen15809 : Nat.Prime 15809 :=
  pock_of 15809 13 3 14 [(2, 6), (19, 1)]
    ⟨extraTen2, extraTen19, trivial⟩ (by decide +kernel)
private theorem extraTen16193 : Nat.Prime 16193 :=
  pock_of 16193 11 5 14 [(2, 6), (23, 1)]
    ⟨extraTen2, extraTen23, trivial⟩ (by decide +kernel)
private theorem extraTen16273 : Nat.Prime 16273 :=
  pock_of 16273 9 5 14 [(113, 1), (2, 4)]
    ⟨extraTen113, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen16421 : Nat.Prime 16421 :=
  pock_of 16421 20 2 15 [(821, 1)]
    ⟨extraTen821, trivial⟩ (by decide +kernel)
private theorem extraTen16823 : Nat.Prime 16823 :=
  pock_of 16823 26 2 15 [(647, 1)]
    ⟨extraTen647, trivial⟩ (by decide +kernel)
private theorem extraTen17021 : Nat.Prime 17021 :=
  pock_of 17021 20 2 15 [(37, 1), (23, 1)]
    ⟨extraTen37, extraTen23, trivial⟩ (by decide +kernel)
private theorem extraTen17863 : Nat.Prime 17863 :=
  pock_of 17863 78 2 15 [(229, 1)]
    ⟨extraTen229, trivial⟩ (by decide +kernel)
private theorem extraTen19543 : Nat.Prime 19543 :=
  pock_of 19543 6 2 15 [(3257, 1)]
    ⟨extraTen3257, trivial⟩ (by decide +kernel)
private theorem extraTen19571 : Nat.Prime 19571 :=
  pock_of 19571 10 2 15 [(103, 1), (19, 1)]
    ⟨extraTen103, extraTen19, trivial⟩ (by decide +kernel)
private theorem extraTen20021 : Nat.Prime 20021 :=
  pock_of 20021 140 2 15 [(13, 1), (11, 1)]
    ⟨extraTen13, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen21001 : Nat.Prime 21001 :=
  pock_of 21001 21 11 15 [(5, 3), (2, 3)]
    ⟨extraTen5, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen23549 : Nat.Prime 23549 :=
  pock_of 23549 28 2 15 [(29, 2)]
    ⟨extraTen29, trivial⟩ (by decide +kernel)
private theorem extraTen24071 : Nat.Prime 24071 :=
  pock_of 24071 10 2 15 [(83, 1), (29, 1)]
    ⟨extraTen83, extraTen29, trivial⟩ (by decide +kernel)
private theorem extraTen24547 : Nat.Prime 24547 :=
  pock_of 24547 6 2 15 [(4091, 1)]
    ⟨extraTen4091, trivial⟩ (by decide +kernel)
private theorem extraTen25793 : Nat.Prime 25793 :=
  pock_of 25793 13 3 15 [(2, 6), (31, 1)]
    ⟨extraTen2, extraTen31, trivial⟩ (by decide +kernel)
private theorem extraTen25847 : Nat.Prime 25847 :=
  pock_of 25847 2 2 15 [(12923, 1)]
    ⟨extraTen12923, trivial⟩ (by decide +kernel)
private theorem extraTen26501 : Nat.Prime 26501 :=
  pock_of 26501 4 2 15 [(5, 3), (53, 1)]
    ⟨extraTen5, extraTen53, trivial⟩ (by decide +kernel)
private theorem extraTen27407 : Nat.Prime 27407 :=
  pock_of 27407 142 2 15 [(193, 1)]
    ⟨extraTen193, trivial⟩ (by decide +kernel)
private theorem extraTen27541 : Nat.Prime 27541 :=
  pock_of 27541 20 5 15 [(3, 4), (17, 1)]
    ⟨extraTen3, extraTen17, trivial⟩ (by decide +kernel)
private theorem extraTen29333 : Nat.Prime 29333 :=
  pock_of 29333 4 2 15 [(7333, 1)]
    ⟨extraTen7333, trivial⟩ (by decide +kernel)
private theorem extraTen30817 : Nat.Prime 30817 :=
  pock_of 30817 9 5 15 [(107, 1), (2, 5)]
    ⟨extraTen107, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen31643 : Nat.Prime 31643 :=
  pock_of 31643 26 2 15 [(1217, 1)]
    ⟨extraTen1217, trivial⟩ (by decide +kernel)
private theorem extraTen32089 : Nat.Prime 32089 :=
  pock_of 32089 168 2 15 [(191, 1)]
    ⟨extraTen191, trivial⟩ (by decide +kernel)
private theorem extraTen32843 : Nat.Prime 32843 :=
  pock_of 32843 2 2 16 [(16421, 1)]
    ⟨extraTen16421, trivial⟩ (by decide +kernel)
private theorem extraTen34061 : Nat.Prime 34061 :=
  pock_of 34061 20 2 16 [(131, 1), (13, 1)]
    ⟨extraTen131, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen36629 : Nat.Prime 36629 :=
  pock_of 36629 4 2 16 [(9157, 1)]
    ⟨extraTen9157, trivial⟩ (by decide +kernel)
private theorem extraTen36767 : Nat.Prime 36767 :=
  pock_of 36767 62 2 16 [(593, 1)]
    ⟨extraTen593, trivial⟩ (by decide +kernel)
private theorem extraTen38039 : Nat.Prime 38039 :=
  pock_of 38039 154 2 16 [(19, 1), (13, 1)]
    ⟨extraTen19, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen38803 : Nat.Prime 38803 :=
  pock_of 38803 174 2 16 [(223, 1)]
    ⟨extraTen223, trivial⟩ (by decide +kernel)
private theorem extraTen38821 : Nat.Prime 38821 :=
  pock_of 38821 60 2 16 [(647, 1)]
    ⟨extraTen647, trivial⟩ (by decide +kernel)
private theorem extraTen39371 : Nat.Prime 39371 :=
  pock_of 39371 10 2 16 [(127, 1), (31, 1)]
    ⟨extraTen127, extraTen31, trivial⟩ (by decide +kernel)
private theorem extraTen40193 : Nat.Prime 40193 :=
  pock_of 40193 157 3 16 [(2, 8)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen46307 : Nat.Prime 46307 :=
  pock_of 46307 2 2 16 [(13, 2), (137, 1)]
    ⟨extraTen13, extraTen137, trivial⟩ (by decide +kernel)
private theorem extraTen46751 : Nat.Prime 46751 :=
  pock_of 46751 22 2 16 [(5, 3), (17, 1)]
    ⟨extraTen5, extraTen17, trivial⟩ (by decide +kernel)
private theorem extraTen47777 : Nat.Prime 47777 :=
  pock_of 47777 32 2 16 [(1493, 1)]
    ⟨extraTen1493, trivial⟩ (by decide +kernel)
private theorem extraTen52289 : Nat.Prime 52289 :=
  pock_of 52289 19 3 16 [(2, 6), (43, 1)]
    ⟨extraTen2, extraTen43, trivial⟩ (by decide +kernel)
private theorem extraTen54541 : Nat.Prime 54541 :=
  pock_of 54541 20 2 16 [(101, 1), (3, 3)]
    ⟨extraTen101, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen55051 : Nat.Prime 55051 :=
  pock_of 55051 150 2 16 [(367, 1)]
    ⟨extraTen367, trivial⟩ (by decide +kernel)
private theorem extraTen60271 : Nat.Prime 60271 :=
  pock_of 60271 30 2 16 [(7, 2), (41, 1)]
    ⟨extraTen7, extraTen41, trivial⟩ (by decide +kernel)
private theorem extraTen63197 : Nat.Prime 63197 :=
  pock_of 63197 28 2 16 [(61, 1), (37, 1)]
    ⟨extraTen61, extraTen37, trivial⟩ (by decide +kernel)
private theorem extraTen65687 : Nat.Prime 65687 :=
  pock_of 65687 2 2 17 [(32843, 1)]
    ⟨extraTen32843, trivial⟩ (by decide +kernel)
private theorem extraTen68659 : Nat.Prime 68659 :=
  pock_of 68659 6 2 17 [(11443, 1)]
    ⟨extraTen11443, trivial⟩ (by decide +kernel)
private theorem extraTen69163 : Nat.Prime 69163 :=
  pock_of 69163 6 2 17 [(11527, 1)]
    ⟨extraTen11527, trivial⟩ (by decide +kernel)
private theorem extraTen71453 : Nat.Prime 71453 :=
  pock_of 71453 4 2 17 [(17863, 1)]
    ⟨extraTen17863, trivial⟩ (by decide +kernel)
private theorem extraTen71983 : Nat.Prime 71983 :=
  pock_of 71983 54 2 17 [(43, 1), (31, 1)]
    ⟨extraTen43, extraTen31, trivial⟩ (by decide +kernel)
private theorem extraTen73259 : Nat.Prime 73259 :=
  pock_of 73259 2 2 17 [(36629, 1)]
    ⟨extraTen36629, trivial⟩ (by decide +kernel)
private theorem extraTen76079 : Nat.Prime 76079 :=
  pock_of 76079 2 2 17 [(38039, 1)]
    ⟨extraTen38039, trivial⟩ (by decide +kernel)
private theorem extraTen77839 : Nat.Prime 77839 :=
  pock_of 77839 6 2 17 [(12973, 1)]
    ⟨extraTen12973, trivial⟩ (by decide +kernel)
private theorem extraTen83423 : Nat.Prime 83423 :=
  pock_of 83423 106 2 17 [(787, 1)]
    ⟨extraTen787, trivial⟩ (by decide +kernel)
private theorem extraTen84523 : Nat.Prime 84523 :=
  pock_of 84523 6 2 17 [(14087, 1)]
    ⟨extraTen14087, trivial⟩ (by decide +kernel)
private theorem extraTen92077 : Nat.Prime 92077 :=
  pock_of 92077 12 2 17 [(7673, 1)]
    ⟨extraTen7673, trivial⟩ (by decide +kernel)
private theorem extraTen92227 : Nat.Prime 92227 :=
  pock_of 92227 114 2 17 [(809, 1)]
    ⟨extraTen809, trivial⟩ (by decide +kernel)
private theorem extraTen92657 : Nat.Prime 92657 :=
  pock_of 92657 16 2 17 [(5791, 1)]
    ⟨extraTen5791, trivial⟩ (by decide +kernel)
private theorem extraTen93503 : Nat.Prime 93503 :=
  pock_of 93503 2 2 17 [(46751, 1)]
    ⟨extraTen46751, trivial⟩ (by decide +kernel)
private theorem extraTen95191 : Nat.Prime 95191 :=
  pock_of 95191 30 2 17 [(167, 1), (19, 1)]
    ⟨extraTen167, extraTen19, trivial⟩ (by decide +kernel)
private theorem extraTen100297 : Nat.Prime 100297 :=
  pock_of 100297 56 3 17 [(199, 1), (3, 2)]
    ⟨extraTen199, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen101081 : Nat.Prime 101081 :=
  pock_of 101081 280 2 17 [(19, 2)]
    ⟨extraTen19, trivial⟩ (by decide +kernel)
private theorem extraTen104801 : Nat.Prime 104801 :=
  pock_of 104801 25 3 17 [(131, 1), (2, 5)]
    ⟨extraTen131, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen107773 : Nat.Prime 107773 :=
  pock_of 107773 84 2 17 [(1283, 1)]
    ⟨extraTen1283, trivial⟩ (by decide +kernel)
private theorem extraTen112087 : Nat.Prime 112087 :=
  pock_of 112087 234 2 17 [(479, 1)]
    ⟨extraTen479, trivial⟩ (by decide +kernel)
private theorem extraTen117431 : Nat.Prime 117431 :=
  pock_of 117431 10 2 17 [(11743, 1)]
    ⟨extraTen11743, trivial⟩ (by decide +kernel)
private theorem extraTen123269 : Nat.Prime 123269 :=
  pock_of 123269 4 2 17 [(30817, 1)]
    ⟨extraTen30817, trivial⟩ (by decide +kernel)
private theorem extraTen128291 : Nat.Prime 128291 :=
  pock_of 128291 10 2 17 [(12829, 1)]
    ⟨extraTen12829, trivial⟩ (by decide +kernel)
private theorem extraTen129169 : Nat.Prime 129169 :=
  pock_of 129169 208 2 17 [(3, 3), (23, 1)]
    ⟨extraTen3, extraTen23, trivial⟩ (by decide +kernel)
private theorem extraTen152393 : Nat.Prime 152393 :=
  pock_of 152393 344 2 18 [(443, 1)]
    ⟨extraTen443, trivial⟩ (by decide +kernel)
private theorem extraTen153511 : Nat.Prime 153511 :=
  pock_of 153511 210 2 18 [(43, 1), (17, 1)]
    ⟨extraTen43, extraTen17, trivial⟩ (by decide +kernel)
private theorem extraTen153623 : Nat.Prime 153623 :=
  pock_of 153623 14 2 18 [(10973, 1)]
    ⟨extraTen10973, trivial⟩ (by decide +kernel)
private theorem extraTen155083 : Nat.Prime 155083 :=
  pock_of 155083 6 2 18 [(25847, 1)]
    ⟨extraTen25847, trivial⟩ (by decide +kernel)
private theorem extraTen157189 : Nat.Prime 157189 :=
  pock_of 157189 12 2 18 [(13099, 1)]
    ⟨extraTen13099, trivial⟩ (by decide +kernel)
private theorem extraTen170179 : Nat.Prime 170179 :=
  pock_of 170179 6 2 18 [(251, 1), (113, 1)]
    ⟨extraTen251, extraTen113, trivial⟩ (by decide +kernel)
private theorem extraTen184711 : Nat.Prime 184711 :=
  pock_of 184711 30 2 18 [(131, 1), (47, 1)]
    ⟨extraTen131, extraTen47, trivial⟩ (by decide +kernel)
private theorem extraTen195929 : Nat.Prime 195929 :=
  pock_of 195929 152 2 18 [(1289, 1)]
    ⟨extraTen1289, trivial⟩ (by decide +kernel)
private theorem extraTen209333 : Nat.Prime 209333 :=
  pock_of 209333 236 2 18 [(887, 1)]
    ⟨extraTen887, trivial⟩ (by decide +kernel)
private theorem extraTen210011 : Nat.Prime 210011 :=
  pock_of 210011 10 2 18 [(21001, 1)]
    ⟨extraTen21001, trivial⟩ (by decide +kernel)
private theorem extraTen210071 : Nat.Prime 210071 :=
  pock_of 210071 70 2 18 [(3001, 1)]
    ⟨extraTen3001, trivial⟩ (by decide +kernel)
private theorem extraTen212923 : Nat.Prime 212923 :=
  pock_of 212923 54 2 18 [(3943, 1)]
    ⟨extraTen3943, trivial⟩ (by decide +kernel)
private theorem extraTen214639 : Nat.Prime 214639 :=
  pock_of 214639 6 2 18 [(431, 1), (83, 1)]
    ⟨extraTen431, extraTen83, trivial⟩ (by decide +kernel)
private theorem extraTen214967 : Nat.Prime 214967 :=
  pock_of 214967 38 2 18 [(5657, 1)]
    ⟨extraTen5657, trivial⟩ (by decide +kernel)
private theorem extraTen218611 : Nat.Prime 218611 :=
  pock_of 218611 70 2 18 [(347, 1), (3, 2)]
    ⟨extraTen347, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen232819 : Nat.Prime 232819 :=
  pock_of 232819 6 2 18 [(38803, 1)]
    ⟨extraTen38803, trivial⟩ (by decide +kernel)
private theorem extraTen234863 : Nat.Prime 234863 :=
  pock_of 234863 2 2 18 [(117431, 1)]
    ⟨extraTen117431, trivial⟩ (by decide +kernel)
private theorem extraTen241049 : Nat.Prime 241049 :=
  pock_of 241049 232 2 18 [(1039, 1)]
    ⟨extraTen1039, trivial⟩ (by decide +kernel)
private theorem extraTen243011 : Nat.Prime 243011 :=
  pock_of 243011 190 2 18 [(1279, 1)]
    ⟨extraTen1279, trivial⟩ (by decide +kernel)
private theorem extraTen287933 : Nat.Prime 287933 :=
  pock_of 287933 4 2 19 [(71983, 1)]
    ⟨extraTen71983, trivial⟩ (by decide +kernel)
private theorem extraTen288853 : Nat.Prime 288853 :=
  pock_of 288853 12 2 19 [(24071, 1)]
    ⟨extraTen24071, trivial⟩ (by decide +kernel)
private theorem extraTen313273 : Nat.Prime 313273 :=
  pock_of 313273 72 2 19 [(229, 1), (19, 1)]
    ⟨extraTen229, extraTen19, trivial⟩ (by decide +kernel)
private theorem extraTen317371 : Nat.Prime 317371 :=
  pock_of 317371 30 2 19 [(149, 1), (71, 1)]
    ⟨extraTen149, extraTen71, trivial⟩ (by decide +kernel)
private theorem extraTen327023 : Nat.Prime 327023 :=
  pock_of 327023 226 2 19 [(1447, 1)]
    ⟨extraTen1447, trivial⟩ (by decide +kernel)
private theorem extraTen356299 : Nat.Prime 356299 :=
  pock_of 356299 258 2 19 [(1381, 1)]
    ⟨extraTen1381, trivial⟩ (by decide +kernel)
private theorem extraTen419527 : Nat.Prime 419527 :=
  pock_of 419527 34 2 19 [(457, 1), (3, 3)]
    ⟨extraTen457, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen419651 : Nat.Prime 419651 :=
  pock_of 419651 154 2 19 [(109, 1), (5, 2)]
    ⟨extraTen109, extraTen5, trivial⟩ (by decide +kernel)
private theorem extraTen423991 : Nat.Prime 423991 :=
  pock_of 423991 630 2 19 [(673, 1)]
    ⟨extraTen673, trivial⟩ (by decide +kernel)
private theorem extraTen460111 : Nat.Prime 460111 :=
  pock_of 460111 30 3 19 [(313, 1), (7, 2)]
    ⟨extraTen313, extraTen7, trivial⟩ (by decide +kernel)
private theorem extraTen525649 : Nat.Prime 525649 :=
  pock_of 525649 48 2 20 [(233, 1), (47, 1)]
    ⟨extraTen233, extraTen47, trivial⟩ (by decide +kernel)
private theorem extraTen553363 : Nat.Prime 553363 :=
  pock_of 553363 6 2 20 [(92227, 1)]
    ⟨extraTen92227, trivial⟩ (by decide +kernel)
private theorem extraTen553601 : Nat.Prime 553601 :=
  pock_of 553601 25 3 20 [(173, 1), (2, 7)]
    ⟨extraTen173, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen554887 : Nat.Prime 554887 :=
  pock_of 554887 522 2 20 [(1063, 1)]
    ⟨extraTen1063, trivial⟩ (by decide +kernel)
private theorem extraTen571147 : Nat.Prime 571147 :=
  pock_of 571147 6 2 20 [(95191, 1)]
    ⟨extraTen95191, trivial⟩ (by decide +kernel)
private theorem extraTen580231 : Nat.Prime 580231 :=
  pock_of 580231 70 3 20 [(307, 1), (3, 3)]
    ⟨extraTen307, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen586073 : Nat.Prime 586073 :=
  pock_of 586073 8 2 20 [(73259, 1)]
    ⟨extraTen73259, trivial⟩ (by decide +kernel)
private theorem extraTen608633 : Nat.Prime 608633 :=
  pock_of 608633 8 2 20 [(76079, 1)]
    ⟨extraTen76079, trivial⟩ (by decide +kernel)
private theorem extraTen654047 : Nat.Prime 654047 :=
  pock_of 654047 2 2 20 [(327023, 1)]
    ⟨extraTen327023, trivial⟩ (by decide +kernel)
private theorem extraTen738977 : Nat.Prime 738977 :=
  pock_of 738977 224 2 20 [(3299, 1)]
    ⟨extraTen3299, trivial⟩ (by decide +kernel)
private theorem extraTen766901 : Nat.Prime 766901 :=
  pock_of 766901 100 2 20 [(7669, 1)]
    ⟨extraTen7669, trivial⟩ (by decide +kernel)
private theorem extraTen804113 : Nat.Prime 804113 :=
  pock_of 804113 464 2 20 [(1733, 1)]
    ⟨extraTen1733, trivial⟩ (by decide +kernel)
private theorem extraTen842887 : Nat.Prime 842887 :=
  pock_of 842887 86 2 20 [(11, 2), (3, 4)]
    ⟨extraTen11, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen953431 : Nat.Prime 953431 :=
  pock_of 953431 30 2 20 [(521, 1), (61, 1)]
    ⟨extraTen521, extraTen61, trivial⟩ (by decide +kernel)
private theorem extraTen958577 : Nat.Prime 958577 :=
  pock_of 958577 16 2 20 [(331, 1), (181, 1)]
    ⟨extraTen331, extraTen181, trivial⟩ (by decide +kernel)
private theorem extraTen971851 : Nat.Prime 971851 :=
  pock_of 971851 66 2 20 [(31, 1), (5, 2), (19, 1)]
    ⟨extraTen31, extraTen5, extraTen19, trivial⟩ (by decide +kernel)
private theorem extraTen1028149 : Nat.Prime 1028149 :=
  pock_of 1028149 132 2 20 [(7789, 1)]
    ⟨extraTen7789, trivial⟩ (by decide +kernel)
private theorem extraTen1177637 : Nat.Prime 1177637 :=
  pock_of 1177637 148 2 21 [(109, 1), (73, 1)]
    ⟨extraTen109, extraTen73, trivial⟩ (by decide +kernel)
private theorem extraTen1231721 : Nat.Prime 1231721 :=
  pock_of 1231721 280 2 21 [(83, 1), (53, 1)]
    ⟨extraTen83, extraTen53, trivial⟩ (by decide +kernel)
private theorem extraTen1530517 : Nat.Prime 1530517 :=
  pock_of 1530517 156 2 21 [(9811, 1)]
    ⟨extraTen9811, trivial⟩ (by decide +kernel)
private theorem extraTen1599823 : Nat.Prime 1599823 :=
  pock_of 1599823 126 2 21 [(12697, 1)]
    ⟨extraTen12697, trivial⟩ (by decide +kernel)
private theorem extraTen1603673 : Nat.Prime 1603673 :=
  pock_of 1603673 392 2 21 [(4091, 1)]
    ⟨extraTen4091, trivial⟩ (by decide +kernel)
private theorem extraTen1604753 : Nat.Prime 1604753 :=
  pock_of 1604753 16 2 21 [(100297, 1)]
    ⟨extraTen100297, trivial⟩ (by decide +kernel)
private theorem extraTen1721807 : Nat.Prime 1721807 :=
  pock_of 1721807 86 2 21 [(20021, 1)]
    ⟨extraTen20021, trivial⟩ (by decide +kernel)
private theorem extraTen1754143 : Nat.Prime 1754143 :=
  pock_of 1754143 78 2 21 [(523, 1), (43, 1)]
    ⟨extraTen523, extraTen43, trivial⟩ (by decide +kernel)
private theorem extraTen1784291 : Nat.Prime 1784291 :=
  pock_of 1784291 190 2 21 [(9391, 1)]
    ⟨extraTen9391, trivial⟩ (by decide +kernel)
private theorem extraTen1820557 : Nat.Prime 1820557 :=
  pock_of 1820557 972 2 21 [(1873, 1)]
    ⟨extraTen1873, trivial⟩ (by decide +kernel)
private theorem extraTen1923169 : Nat.Prime 1923169 :=
  pock_of 1923169 897 7 21 [(67, 1), (2, 5)]
    ⟨extraTen67, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen2074753 : Nat.Prime 2074753 :=
  pock_of 2074753 1152 2 21 [(1801, 1)]
    ⟨extraTen1801, trivial⟩ (by decide +kernel)
private theorem extraTen2159327 : Nat.Prime 2159327 :=
  pock_of 2159327 1378 2 22 [(1567, 1)]
    ⟨extraTen1567, trivial⟩ (by decide +kernel)
private theorem extraTen2371351 : Nat.Prime 2371351 :=
  pock_of 2371351 150 2 22 [(15809, 1)]
    ⟨extraTen15809, trivial⟩ (by decide +kernel)
private theorem extraTen2607359 : Nat.Prime 2607359 :=
  pock_of 2607359 26 2 22 [(347, 1), (17, 2)]
    ⟨extraTen347, extraTen17, trivial⟩ (by decide +kernel)
private theorem extraTen2628107 : Nat.Prime 2628107 :=
  pock_of 2628107 26 2 22 [(101081, 1)]
    ⟨extraTen101081, trivial⟩ (by decide +kernel)
private theorem extraTen2643581 : Nat.Prime 2643581 :=
  pock_of 2643581 20 2 22 [(1009, 1), (131, 1)]
    ⟨extraTen1009, extraTen131, trivial⟩ (by decide +kernel)
private theorem extraTen2987113 : Nat.Prime 2987113 :=
  pock_of 2987113 1704 2 22 [(1753, 1)]
    ⟨extraTen1753, trivial⟩ (by decide +kernel)
private theorem extraTen3265021 : Nat.Prime 3265021 :=
  pock_of 3265021 180 2 22 [(97, 1), (17, 1), (11, 1)]
    ⟨extraTen97, extraTen17, extraTen11, trivial⟩ (by decide +kernel)
private theorem extraTen3357209 : Nat.Prime 3357209 :=
  pock_of 3357209 8 2 22 [(419651, 1)]
    ⟨extraTen419651, trivial⟩ (by decide +kernel)
private theorem extraTen4244827 : Nat.Prime 4244827 :=
  pock_of 4244827 6 2 23 [(1597, 1), (443, 1)]
    ⟨extraTen1597, extraTen443, trivial⟩ (by decide +kernel)
private theorem extraTen4346761 : Nat.Prime 4346761 :=
  pock_of 4346761 1320 2 23 [(89, 1), (37, 1)]
    ⟨extraTen89, extraTen37, trivial⟩ (by decide +kernel)
private theorem extraTen4428283 : Nat.Prime 4428283 :=
  pock_of 4428283 138 2 23 [(32089, 1)]
    ⟨extraTen32089, trivial⟩ (by decide +kernel)
private theorem extraTen4443181 : Nat.Prime 4443181 :=
  pock_of 4443181 420 2 23 [(149, 1), (71, 1)]
    ⟨extraTen149, extraTen71, trivial⟩ (by decide +kernel)
private theorem extraTen5005381 : Nat.Prime 5005381 :=
  pock_of 5005381 60 2 23 [(83423, 1)]
    ⟨extraTen83423, trivial⟩ (by decide +kernel)
private theorem extraTen5105341 : Nat.Prime 5105341 :=
  pock_of 5105341 180 2 23 [(251, 1), (113, 1)]
    ⟨extraTen251, extraTen113, trivial⟩ (by decide +kernel)
private theorem extraTen6867389 : Nat.Prime 6867389 :=
  pock_of 6867389 748 2 23 [(9181, 1)]
    ⟨extraTen9181, trivial⟩ (by decide +kernel)
private theorem extraTen7068571 : Nat.Prime 7068571 :=
  pock_of 7068571 570 2 23 [(12401, 1)]
    ⟨extraTen12401, trivial⟩ (by decide +kernel)
private theorem extraTen7416361 : Nat.Prime 7416361 :=
  pock_of 7416361 280 3 23 [(3, 5), (109, 1)]
    ⟨extraTen3, extraTen109, trivial⟩ (by decide +kernel)
private theorem extraTen7464731 : Nat.Prime 7464731 :=
  pock_of 7464731 70 3 23 [(631, 1), (13, 2)]
    ⟨extraTen631, extraTen13, trivial⟩ (by decide +kernel)
private theorem extraTen8205023 : Nat.Prime 8205023 :=
  pock_of 8205023 14 2 23 [(586073, 1)]
    ⟨extraTen586073, trivial⟩ (by decide +kernel)
private theorem extraTen8299013 : Nat.Prime 8299013 :=
  pock_of 8299013 4 2 23 [(2074753, 1)]
    ⟨extraTen2074753, trivial⟩ (by decide +kernel)
private theorem extraTen8540621 : Nat.Prime 8540621 :=
  pock_of 8540621 220 2 24 [(38821, 1)]
    ⟨extraTen38821, trivial⟩ (by decide +kernel)
private theorem extraTen9446329 : Nat.Prime 9446329 :=
  pock_of 9446329 216 2 24 [(433, 1), (101, 1)]
    ⟨extraTen433, extraTen101, trivial⟩ (by decide +kernel)
private theorem extraTen10948139 : Nat.Prime 10948139 :=
  pock_of 10948139 46 2 24 [(29, 2), (283, 1)]
    ⟨extraTen29, extraTen283, trivial⟩ (by decide +kernel)
private theorem extraTen11773987 : Nat.Prime 11773987 :=
  pock_of 11773987 1302 2 24 [(9043, 1)]
    ⟨extraTen9043, trivial⟩ (by decide +kernel)
private theorem extraTen13480147 : Nat.Prime 13480147 :=
  pock_of 13480147 1098 2 24 [(12277, 1)]
    ⟨extraTen12277, trivial⟩ (by decide +kernel)
private theorem extraTen14780653 : Nat.Prime 14780653 :=
  pock_of 14780653 12 2 24 [(1231721, 1)]
    ⟨extraTen1231721, trivial⟩ (by decide +kernel)
private theorem extraTen15751691 : Nat.Prime 15751691 :=
  pock_of 15751691 170 2 24 [(92657, 1)]
    ⟨extraTen92657, trivial⟩ (by decide +kernel)
private theorem extraTen16598027 : Nat.Prime 16598027 :=
  pock_of 16598027 2 2 24 [(8299013, 1)]
    ⟨extraTen8299013, trivial⟩ (by decide +kernel)
private theorem extraTen17161759 : Nat.Prime 17161759 :=
  pock_of 17161759 18 2 25 [(953431, 1)]
    ⟨extraTen953431, trivial⟩ (by decide +kernel)
private theorem extraTen18975283 : Nat.Prime 18975283 :=
  pock_of 18975283 6 2 25 [(3257, 1), (971, 1)]
    ⟨extraTen3257, extraTen971, trivial⟩ (by decide +kernel)
private theorem extraTen19192897 : Nat.Prime 19192897 :=
  pock_of 19192897 783 5 25 [(383, 1), (2, 6)]
    ⟨extraTen383, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen22465747 : Nat.Prime 22465747 :=
  pock_of 22465747 954 2 25 [(23549, 1)]
    ⟨extraTen23549, trivial⟩ (by decide +kernel)
private theorem extraTen28697803 : Nat.Prime 28697803 :=
  pock_of 28697803 714 2 25 [(40193, 1)]
    ⟨extraTen40193, trivial⟩ (by decide +kernel)
private theorem extraTen29503853 : Nat.Prime 29503853 :=
  pock_of 29503853 1876 2 25 [(15727, 1)]
    ⟨extraTen15727, trivial⟩ (by decide +kernel)
private theorem extraTen30237091 : Nat.Prime 30237091 :=
  pock_of 30237091 390 2 25 [(61, 1), (41, 1), (31, 1)]
    ⟨extraTen61, extraTen41, extraTen31, trivial⟩ (by decide +kernel)
private theorem extraTen31722973 : Nat.Prime 31722973 :=
  pock_of 31722973 12 2 25 [(2643581, 1)]
    ⟨extraTen2643581, trivial⟩ (by decide +kernel)
private theorem extraTen33641327 : Nat.Prime 33641327 :=
  pock_of 33641327 106 2 26 [(317371, 1)]
    ⟨extraTen317371, trivial⟩ (by decide +kernel)
private theorem extraTen34156781 : Nat.Prime 34156781 :=
  pock_of 34156781 4060 2 26 [(179, 1), (47, 1)]
    ⟨extraTen179, extraTen47, trivial⟩ (by decide +kernel)
private theorem extraTen35859877 : Nat.Prime 35859877 :=
  pock_of 35859877 156 2 26 [(503, 1), (457, 1)]
    ⟨extraTen503, extraTen457, trivial⟩ (by decide +kernel)
private theorem extraTen37785317 : Nat.Prime 37785317 :=
  pock_of 37785317 4 2 26 [(9446329, 1)]
    ⟨extraTen9446329, trivial⟩ (by decide +kernel)
private theorem extraTen41039189 : Nat.Prime 41039189 :=
  pock_of 41039189 4 2 26 [(4099, 1), (2503, 1)]
    ⟨extraTen4099, extraTen2503, trivial⟩ (by decide +kernel)
private theorem extraTen41723579 : Nat.Prime 41723579 :=
  pock_of 41723579 26 2 26 [(1604753, 1)]
    ⟨extraTen1604753, trivial⟩ (by decide +kernel)
private theorem extraTen43684519 : Nat.Prime 43684519 :=
  pock_of 43684519 186 2 26 [(234863, 1)]
    ⟨extraTen234863, trivial⟩ (by decide +kernel)
private theorem extraTen44701249 : Nat.Prime 44701249 :=
  pock_of 44701249 192 2 26 [(232819, 1)]
    ⟨extraTen232819, trivial⟩ (by decide +kernel)
private theorem extraTen45177623 : Nat.Prime 45177623 :=
  pock_of 45177623 658 2 26 [(68659, 1)]
    ⟨extraTen68659, trivial⟩ (by decide +kernel)
private theorem extraTen47392381 : Nat.Prime 47392381 :=
  pock_of 47392381 1260 3 26 [(1297, 1), (29, 1)]
    ⟨extraTen1297, extraTen29, trivial⟩ (by decide +kernel)
private theorem extraTen52053809 : Nat.Prime 52053809 :=
  pock_of 52053809 4112 2 26 [(12659, 1)]
    ⟨extraTen12659, trivial⟩ (by decide +kernel)
private theorem extraTen57461741 : Nat.Prime 57461741 :=
  pock_of 57461741 5180 2 26 [(11093, 1)]
    ⟨extraTen11093, trivial⟩ (by decide +kernel)
private theorem extraTen59593691 : Nat.Prime 59593691 :=
  pock_of 59593691 2470 2 26 [(1049, 1), (23, 1)]
    ⟨extraTen1049, extraTen23, trivial⟩ (by decide +kernel)
private theorem extraTen62132599 : Nat.Prime 62132599 :=
  pock_of 62132599 198 2 26 [(2777, 1), (113, 1)]
    ⟨extraTen2777, extraTen113, trivial⟩ (by decide +kernel)
private theorem extraTen65048429 : Nat.Prime 65048429 :=
  pock_of 65048429 332 2 26 [(195929, 1)]
    ⟨extraTen195929, trivial⟩ (by decide +kernel)
private theorem extraTen67964863 : Nat.Prime 67964863 :=
  pock_of 67964863 5586 2 27 [(23, 3)]
    ⟨extraTen23, trivial⟩ (by decide +kernel)
private theorem extraTen70247461 : Nat.Prime 70247461 :=
  pock_of 70247461 2220 2 27 [(31643, 1)]
    ⟨extraTen31643, trivial⟩ (by decide +kernel)
private theorem extraTen77624749 : Nat.Prime 77624749 :=
  pock_of 77624749 4932 2 27 [(15739, 1)]
    ⟨extraTen15739, trivial⟩ (by decide +kernel)
private theorem extraTen83447159 : Nat.Prime 83447159 :=
  pock_of 83447159 2 2 27 [(41723579, 1)]
    ⟨extraTen41723579, trivial⟩ (by decide +kernel)
private theorem extraTen85180957 : Nat.Prime 85180957 :=
  pock_of 85180957 3108 2 27 [(27407, 1)]
    ⟨extraTen27407, trivial⟩ (by decide +kernel)
private theorem extraTen86545609 : Nat.Prime 86545609 :=
  pock_of 86545609 456 2 27 [(3581, 1), (53, 1)]
    ⟨extraTen3581, extraTen53, trivial⟩ (by decide +kernel)
private theorem extraTen93009629 : Nat.Prime 93009629 :=
  pock_of 93009629 244 2 27 [(4283, 1), (89, 1)]
    ⟨extraTen4283, extraTen89, trivial⟩ (by decide +kernel)
private theorem extraTen94961369 : Nat.Prime 94961369 :=
  pock_of 94961369 3448 2 27 [(27541, 1)]
    ⟨extraTen27541, trivial⟩ (by decide +kernel)
private theorem extraTen109793219 : Nat.Prime 109793219 :=
  pock_of 109793219 118 2 27 [(1109, 1), (839, 1)]
    ⟨extraTen1109, extraTen839, trivial⟩ (by decide +kernel)
private theorem extraTen114923483 : Nat.Prime 114923483 :=
  pock_of 114923483 2 2 27 [(57461741, 1)]
    ⟨extraTen57461741, trivial⟩ (by decide +kernel)
private theorem extraTen137130883 : Nat.Prime 137130883 :=
  pock_of 137130883 42 2 28 [(3265021, 1)]
    ⟨extraTen3265021, trivial⟩ (by decide +kernel)
private theorem extraTen139736941 : Nat.Prime 139736941 :=
  pock_of 139736941 7140 2 28 [(19571, 1)]
    ⟨extraTen19571, trivial⟩ (by decide +kernel)
private theorem extraTen143439509 : Nat.Prime 143439509 :=
  pock_of 143439509 4 2 28 [(35859877, 1)]
    ⟨extraTen35859877, trivial⟩ (by decide +kernel)
private theorem extraTen160850603 : Nat.Prime 160850603 :=
  pock_of 160850603 22 2 28 [(2719, 1), (2689, 1)]
    ⟨extraTen2719, extraTen2689, trivial⟩ (by decide +kernel)
private theorem extraTen164892691 : Nat.Prime 164892691 :=
  pock_of 164892691 1530 2 28 [(107773, 1)]
    ⟨extraTen107773, trivial⟩ (by decide +kernel)
private theorem extraTen182804749 : Nat.Prime 182804749 :=
  pock_of 182804749 2436 2 28 [(743, 1), (101, 1)]
    ⟨extraTen743, extraTen101, trivial⟩ (by decide +kernel)
private theorem extraTen193017683 : Nat.Prime 193017683 :=
  pock_of 193017683 286 2 28 [(7583, 1), (89, 1)]
    ⟨extraTen7583, extraTen89, trivial⟩ (by decide +kernel)
private theorem extraTen212292779 : Nat.Prime 212292779 :=
  pock_of 212292779 1894 2 28 [(112087, 1)]
    ⟨extraTen112087, trivial⟩ (by decide +kernel)
private theorem extraTen238087481 : Nat.Prime 238087481 :=
  pock_of 238087481 760 2 28 [(313273, 1)]
    ⟨extraTen313273, trivial⟩ (by decide +kernel)
private theorem extraTen258697207 : Nat.Prime 258697207 :=
  pock_of 258697207 54 2 28 [(3469, 1), (1381, 1)]
    ⟨extraTen3469, extraTen1381, trivial⟩ (by decide +kernel)
private theorem extraTen262160209 : Nat.Prime 262160209 :=
  pock_of 262160209 144 2 28 [(1820557, 1)]
    ⟨extraTen1820557, trivial⟩ (by decide +kernel)
private theorem extraTen360593521 : Nat.Prime 360593521 :=
  pock_of 360593521 1680 2 29 [(214639, 1)]
    ⟨extraTen214639, trivial⟩ (by decide +kernel)
private theorem extraTen386035367 : Nat.Prime 386035367 :=
  pock_of 386035367 2 2 29 [(193017683, 1)]
    ⟨extraTen193017683, trivial⟩ (by decide +kernel)
private theorem extraTen397912321 : Nat.Prime 397912321 :=
  pock_of 397912321 585 19 29 [(2657, 1), (2, 8)]
    ⟨extraTen2657, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen410251151 : Nat.Prime 410251151 :=
  pock_of 410251151 50 2 29 [(8205023, 1)]
    ⟨extraTen8205023, trivial⟩ (by decide +kernel)
private theorem extraTen712832573 : Nat.Prime 712832573 :=
  pock_of 712832573 236 2 30 [(2311, 1), (1307, 1)]
    ⟨extraTen2311, extraTen1307, trivial⟩ (by decide +kernel)
private theorem extraTen744866491 : Nat.Prime 744866491 :=
  pock_of 744866491 30 2 30 [(9733, 1), (2551, 1)]
    ⟨extraTen9733, extraTen2551, trivial⟩ (by decide +kernel)
private theorem extraTen780581149 : Nat.Prime 780581149 :=
  pock_of 780581149 12 2 30 [(65048429, 1)]
    ⟨extraTen65048429, trivial⟩ (by decide +kernel)
private theorem extraTen920230127 : Nat.Prime 920230127 :=
  pock_of 920230127 134 2 30 [(6867389, 1)]
    ⟨extraTen6867389, trivial⟩ (by decide +kernel)
private theorem extraTen1023760237 : Nat.Prime 1023760237 :=
  pock_of 1023760237 1068 2 30 [(958577, 1)]
    ⟨extraTen958577, trivial⟩ (by decide +kernel)
private theorem extraTen1084262953 : Nat.Prime 1084262953 :=
  pock_of 1084262953 24 2 31 [(45177623, 1)]
    ⟨extraTen45177623, trivial⟩ (by decide +kernel)
private theorem extraTen1092945089 : Nat.Prime 1092945089 :=
  pock_of 1092945089 15296 2 31 [(71453, 1)]
    ⟨extraTen71453, trivial⟩ (by decide +kernel)
private theorem extraTen1134670217 : Nat.Prime 1134670217 :=
  pock_of 1134670217 424 2 31 [(2383, 1), (1123, 1)]
    ⟨extraTen2383, extraTen1123, trivial⟩ (by decide +kernel)
private theorem extraTen1274137181 : Nat.Prime 1274137181 :=
  pock_of 1274137181 740 2 31 [(1721807, 1)]
    ⟨extraTen1721807, trivial⟩ (by decide +kernel)
private theorem extraTen1348559743 : Nat.Prime 1348559743 :=
  pock_of 1348559743 14646 2 31 [(92077, 1)]
    ⟨extraTen92077, trivial⟩ (by decide +kernel)
private theorem extraTen1445711081 : Nat.Prime 1445711081 :=
  pock_of 1445711081 440 2 31 [(2309, 1), (1423, 1)]
    ⟨extraTen2309, extraTen1423, trivial⟩ (by decide +kernel)
private theorem extraTen2232231097 : Nat.Prime 2232231097 :=
  pock_of 2232231097 24 2 32 [(93009629, 1)]
    ⟨extraTen93009629, trivial⟩ (by decide +kernel)
private theorem extraTen2342622889 : Nat.Prime 2342622889 :=
  pock_of 2342622889 8136 2 32 [(287933, 1)]
    ⟨extraTen287933, trivial⟩ (by decide +kernel)
private theorem extraTen2370148021 : Nat.Prime 2370148021 :=
  pock_of 2370148021 540 2 32 [(2273, 1), (1931, 1)]
    ⟨extraTen2273, extraTen1931, trivial⟩ (by decide +kernel)
private theorem extraTen2635037257 : Nat.Prime 2635037257 :=
  pock_of 2635037257 24 2 32 [(109793219, 1)]
    ⟨extraTen109793219, trivial⟩ (by decide +kernel)
private theorem extraTen2724043037 : Nat.Prime 2724043037 :=
  pock_of 2724043037 17732 2 32 [(153623, 1)]
    ⟨extraTen153623, trivial⟩ (by decide +kernel)
private theorem extraTen3134061263 : Nat.Prime 3134061263 :=
  pock_of 3134061263 58 2 32 [(26501, 1), (2039, 1)]
    ⟨extraTen26501, extraTen2039, trivial⟩ (by decide +kernel)
private theorem extraTen3291141193 : Nat.Prime 3291141193 :=
  pock_of 3291141193 24 2 32 [(137130883, 1)]
    ⟨extraTen137130883, trivial⟩ (by decide +kernel)
private theorem extraTen4282290967 : Nat.Prime 4282290967 :=
  pock_of 4282290967 258 2 32 [(16598027, 1)]
    ⟨extraTen16598027, trivial⟩ (by decide +kernel)
private theorem extraTen6130957841 : Nat.Prime 6130957841 :=
  pock_of 6130957841 560 2 33 [(10948139, 1)]
    ⟨extraTen10948139, trivial⟩ (by decide +kernel)
private theorem extraTen6142561423 : Nat.Prime 6142561423 :=
  pock_of 6142561423 6 2 33 [(1023760237, 1)]
    ⟨extraTen1023760237, trivial⟩ (by decide +kernel)
private theorem extraTen6325213073 : Nat.Prime 6325213073 :=
  pock_of 6325213073 37168 2 33 [(170179, 1)]
    ⟨extraTen170179, trivial⟩ (by decide +kernel)
private theorem extraTen7880124799 : Nat.Prime 7880124799 :=
  pock_of 7880124799 4914 2 33 [(15569, 1), (103, 1)]
    ⟨extraTen15569, extraTen103, trivial⟩ (by decide +kernel)
private theorem extraTen10096737943 : Nat.Prime 10096737943 :=
  pock_of 10096737943 96342 2 34 [(104801, 1)]
    ⟨extraTen104801, trivial⟩ (by decide +kernel)
private theorem extraTen10385473081 : Nat.Prime 10385473081 :=
  pock_of 10385473081 120 2 34 [(86545609, 1)]
    ⟨extraTen86545609, trivial⟩ (by decide +kernel)
private theorem extraTen10719366109 : Nat.Prime 10719366109 :=
  pock_of 10719366109 69828 2 34 [(153511, 1)]
    ⟨extraTen153511, trivial⟩ (by decide +kernel)
private theorem extraTen10834345897 : Nat.Prime 10834345897 :=
  pock_of 10834345897 264 2 34 [(41039189, 1)]
    ⟨extraTen41039189, trivial⟩ (by decide +kernel)
private theorem extraTen11764690571 : Nat.Prime 11764690571 :=
  pock_of 11764690571 370 2 34 [(19543, 1), (1627, 1)]
    ⟨extraTen19543, extraTen1627, trivial⟩ (by decide +kernel)
private theorem extraTen11974765009 : Nat.Prime 11974765009 :=
  pock_of 11974765009 7824 2 34 [(1530517, 1)]
    ⟨extraTen1530517, trivial⟩ (by decide +kernel)
private theorem extraTen12606615239 : Nat.Prime 12606615239 :=
  pock_of 12606615239 2254 2 34 [(313, 1), (167, 1), (107, 1)]
    ⟨extraTen313, extraTen167, extraTen107, trivial⟩ (by decide +kernel)
private theorem extraTen12752487613 : Nat.Prime 12752487613 :=
  pock_of 12752487613 7236 2 34 [(1861, 1), (947, 1)]
    ⟨extraTen1861, extraTen947, trivial⟩ (by decide +kernel)
private theorem extraTen13164564773 : Nat.Prime 13164564773 :=
  pock_of 13164564773 4 2 34 [(3291141193, 1)]
    ⟨extraTen3291141193, trivial⟩ (by decide +kernel)
private theorem extraTen16774855297 : Nat.Prime 16774855297 :=
  pock_of 16774855297 384 2 34 [(43684519, 1)]
    ⟨extraTen43684519, trivial⟩ (by decide +kernel)
private theorem extraTen17142571871 : Nat.Prime 17142571871 :=
  pock_of 17142571871 26210 2 34 [(654047, 1)]
    ⟨extraTen654047, trivial⟩ (by decide +kernel)
private theorem extraTen33137243899 : Nat.Prime 33137243899 :=
  pock_of 33137243899 7458 2 35 [(4443181, 1)]
    ⟨extraTen4443181, trivial⟩ (by decide +kernel)
private theorem extraTen35273039401 : Nat.Prime 35273039401 :=
  pock_of 35273039401 84600 3 36 [(1423, 1), (293, 1)]
    ⟨extraTen1423, extraTen293, trivial⟩ (by decide +kernel)
private theorem extraTen35303273521 : Nat.Prime 35303273521 :=
  pock_of 35303273521 18960 2 36 [(1429, 1), (1303, 1)]
    ⟨extraTen1429, extraTen1303, trivial⟩ (by decide +kernel)
private theorem extraTen39358608739 : Nat.Prime 39358608739 :=
  pock_of 39358608739 906 2 36 [(29333, 1), (1481, 1)]
    ⟨extraTen29333, extraTen1481, trivial⟩ (by decide +kernel)
private theorem extraTen41856465617 : Nat.Prime 41856465617 :=
  pock_of 41856465617 5488 2 36 [(15661, 1), (487, 1)]
    ⟨extraTen15661, extraTen487, trivial⟩ (by decide +kernel)
private theorem extraTen46327901531 : Nat.Prime 46327901531 :=
  pock_of 46327901531 590 2 36 [(84523, 1), (929, 1)]
    ⟨extraTen84523, extraTen929, trivial⟩ (by decide +kernel)
private theorem extraTen54911900299 : Nat.Prime 54911900299 :=
  pock_of 54911900299 138 2 36 [(397912321, 1)]
    ⟨extraTen397912321, trivial⟩ (by decide +kernel)
private theorem extraTen72174509311 : Nat.Prime 72174509311 :=
  pock_of 72174509311 30 2 37 [(212923, 1), (11299, 1)]
    ⟨extraTen212923, extraTen11299, trivial⟩ (by decide +kernel)
private theorem extraTen79997393617 : Nat.Prime 79997393617 :=
  pock_of 79997393617 336 2 37 [(238087481, 1)]
    ⟨extraTen238087481, trivial⟩ (by decide +kernel)
private theorem extraTen111349165273 : Nat.Prime 111349165273 :=
  pock_of 111349165273 68808 3 37 [(4889, 1), (331, 1)]
    ⟨extraTen4889, extraTen331, trivial⟩ (by decide +kernel)
private theorem extraTen112268501327 : Nat.Prime 112268501327 :=
  pock_of 112268501327 1318 2 37 [(85180957, 1)]
    ⟨extraTen85180957, trivial⟩ (by decide +kernel)
private theorem extraTen119666719441 : Nat.Prime 119666719441 :=
  pock_of 119666719441 209520 2 37 [(571147, 1)]
    ⟨extraTen571147, trivial⟩ (by decide +kernel)
private theorem extraTen123839048323 : Nat.Prime 123839048323 :=
  pock_of 123839048323 7326 2 37 [(155083, 1), (109, 1)]
    ⟨extraTen155083, extraTen109, trivial⟩ (by decide +kernel)
private theorem extraTen125180975503 : Nat.Prime 125180975503 :=
  pock_of 125180975503 1782 2 37 [(70247461, 1)]
    ⟨extraTen70247461, trivial⟩ (by decide +kernel)
private theorem extraTen146407604003 : Nat.Prime 146407604003 :=
  pock_of 146407604003 33682 2 38 [(4346761, 1)]
    ⟨extraTen4346761, trivial⟩ (by decide +kernel)
private theorem extraTen159342127411 : Nat.Prime 159342127411 :=
  pock_of 159342127411 60630 2 38 [(2628107, 1)]
    ⟨extraTen2628107, trivial⟩ (by decide +kernel)
private theorem extraTen165768537521 : Nat.Prime 165768537521 :=
  pock_of 165768537521 3760 3 38 [(15271, 1), (2887, 1)]
    ⟨extraTen15271, extraTen2887, trivial⟩ (by decide +kernel)
private theorem extraTen172186773197 : Nat.Prime 172186773197 :=
  pock_of 172186773197 556 2 38 [(36767, 1), (8423, 1)]
    ⟨extraTen36767, extraTen8423, trivial⟩ (by decide +kernel)
private theorem extraTen205719441953 : Nat.Prime 205719441953 :=
  pock_of 205719441953 86752 2 38 [(2371351, 1)]
    ⟨extraTen2371351, trivial⟩ (by decide +kernel)
private theorem extraTen220714482277 : Nat.Prime 220714482277 :=
  pock_of 220714482277 36 2 38 [(6130957841, 1)]
    ⟨extraTen6130957841, trivial⟩ (by decide +kernel)
private theorem extraTen238579752347 : Nat.Prime 238579752347 :=
  pock_of 238579752347 2938 2 38 [(52289, 1), (1553, 1)]
    ⟨extraTen52289, extraTen1553, trivial⟩ (by decide +kernel)
private theorem extraTen275192035619 : Nat.Prime 275192035619 :=
  pock_of 275192035619 17954 2 39 [(46307, 1), (331, 1)]
    ⟨extraTen46307, extraTen331, trivial⟩ (by decide +kernel)
private theorem extraTen301269221243 : Nat.Prime 301269221243 :=
  pock_of 301269221243 89738 2 39 [(3357209, 1)]
    ⟨extraTen3357209, trivial⟩ (by decide +kernel)
private theorem extraTen302158337777 : Nat.Prime 302158337777 :=
  pock_of 302158337777 1168 2 39 [(258697207, 1)]
    ⟨extraTen258697207, trivial⟩ (by decide +kernel)
private theorem extraTen326047043299 : Nat.Prime 326047043299 :=
  pock_of 326047043299 8742 2 39 [(1499, 1), (179, 1), (139, 1)]
    ⟨extraTen1499, extraTen179, extraTen139, trivial⟩ (by decide +kernel)
private theorem extraTen330069416879 : Nat.Prime 330069416879 :=
  pock_of 330069416879 302 2 39 [(1092945089, 1)]
    ⟨extraTen1092945089, trivial⟩ (by decide +kernel)
private theorem extraTen402642864917 : Nat.Prime 402642864917 :=
  pock_of 402642864917 1396 2 39 [(553601, 1), (521, 1)]
    ⟨extraTen553601, extraTen521, trivial⟩ (by decide +kernel)
private theorem extraTen426491518463 : Nat.Prime 426491518463 :=
  pock_of 426491518463 206 2 39 [(214967, 1), (9631, 1)]
    ⟨extraTen214967, extraTen9631, trivial⟩ (by decide +kernel)
private theorem extraTen444581196271 : Nat.Prime 444581196271 :=
  pock_of 444581196271 570 2 39 [(60271, 1), (12941, 1)]
    ⟨extraTen60271, extraTen12941, trivial⟩ (by decide +kernel)
private theorem extraTen500723902013 : Nat.Prime 500723902013 :=
  pock_of 500723902013 4 2 39 [(125180975503, 1)]
    ⟨extraTen125180975503, trivial⟩ (by decide +kernel)
private theorem extraTen572765416193 : Nat.Prime 572765416193 :=
  pock_of 572765416193 256 2 40 [(65687, 1), (34061, 1)]
    ⟨extraTen65687, extraTen34061, trivial⟩ (by decide +kernel)
private theorem extraTen826862118259 : Nat.Prime 826862118259 :=
  pock_of 826862118259 516846 2 40 [(1599823, 1)]
    ⟨extraTen1599823, trivial⟩ (by decide +kernel)
private theorem extraTen872006320957 : Nat.Prime 872006320957 :=
  pock_of 872006320957 205428 2 40 [(4244827, 1)]
    ⟨extraTen4244827, trivial⟩ (by decide +kernel)
private theorem extraTen883138650769 : Nat.Prime 883138650769 :=
  pock_of 883138650769 1584 2 40 [(766901, 1), (727, 1)]
    ⟨extraTen766901, extraTen727, trivial⟩ (by decide +kernel)
private theorem extraTen1070572741751 : Nat.Prime 1070572741751 :=
  pock_of 1070572741751 250 2 40 [(4282290967, 1)]
    ⟨extraTen4282290967, trivial⟩ (by decide +kernel)
private theorem extraTen1364704106237 : Nat.Prime 1364704106237 :=
  pock_of 1364704106237 116 2 41 [(11764690571, 1)]
    ⟨extraTen11764690571, trivial⟩ (by decide +kernel)
private theorem extraTen1864388056649 : Nat.Prime 1864388056649 :=
  pock_of 1864388056649 25688 2 41 [(419527, 1), (173, 1)]
    ⟨extraTen419527, extraTen173, trivial⟩ (by decide +kernel)
private theorem extraTen2835476538691 : Nat.Prime 2835476538691 :=
  pock_of 2835476538691 149430 2 42 [(18975283, 1)]
    ⟨extraTen18975283, trivial⟩ (by decide +kernel)
private theorem extraTen3295051891199 : Nat.Prime 3295051891199 :=
  pock_of 3295051891199 122 2 42 [(288853, 1), (93503, 1)]
    ⟨extraTen288853, extraTen93503, trivial⟩ (by decide +kernel)
private theorem extraTen3451635887099 : Nat.Prime 3451635887099 :=
  pock_of 3451635887099 322 2 42 [(10719366109, 1)]
    ⟨extraTen10719366109, trivial⟩ (by decide +kernel)
private theorem extraTen3956595142583 : Nat.Prime 3956595142583 :=
  pock_of 3956595142583 4262 2 42 [(54541, 1), (17021, 1)]
    ⟨extraTen54541, extraTen17021, trivial⟩ (by decide +kernel)
private theorem extraTen4797608614943 : Nat.Prime 4797608614943 :=
  pock_of 4797608614943 286 2 43 [(16774855297, 1)]
    ⟨extraTen16774855297, trivial⟩ (by decide +kernel)
private theorem extraTen6127123340939 : Nat.Prime 6127123340939 :=
  pock_of 6127123340939 458 2 43 [(243011, 1), (55051, 1)]
    ⟨extraTen243011, extraTen55051, trivial⟩ (by decide +kernel)
private theorem extraTen7871739519977 : Nat.Prime 7871739519977 :=
  pock_of 7871739519977 208328 2 43 [(37785317, 1)]
    ⟨extraTen37785317, trivial⟩ (by decide +kernel)
private theorem extraTen7969485626749 : Nat.Prime 7969485626749 :=
  pock_of 7969485626749 77004 2 43 [(1754143, 1), (59, 1)]
    ⟨extraTen1754143, extraTen59, trivial⟩ (by decide +kernel)
private theorem extraTen10802801697427 : Nat.Prime 10802801697427 :=
  pock_of 10802801697427 306 2 44 [(35303273521, 1)]
    ⟨extraTen35303273521, trivial⟩ (by decide +kernel)
private theorem extraTen12617730644839 : Nat.Prime 12617730644839 :=
  pock_of 12617730644839 4026 2 44 [(3134061263, 1)]
    ⟨extraTen3134061263, trivial⟩ (by decide +kernel)
private theorem extraTen20328123935071 : Nat.Prime 20328123935071 :=
  pock_of 20328123935071 864990 2 45 [(6451, 1), (3643, 1)]
    ⟨extraTen6451, extraTen3643, trivial⟩ (by decide +kernel)
private theorem extraTen24725906134487 : Nat.Prime 24725906134487 :=
  pock_of 24725906134487 19406 2 45 [(1274137181, 1)]
    ⟨extraTen1274137181, trivial⟩ (by decide +kernel)
private theorem extraTen25353082741699 : Nat.Prime 25353082741699 :=
  pock_of 25353082741699 303822 2 45 [(83447159, 1)]
    ⟨extraTen83447159, trivial⟩ (by decide +kernel)
private theorem extraTen26237945626271 : Nat.Prime 26237945626271 :=
  pock_of 26237945626271 70 2 45 [(1784291, 1), (210071, 1)]
    ⟨extraTen1784291, extraTen210071, trivial⟩ (by decide +kernel)
private theorem extraTen27059992801861 : Nat.Prime 27059992801861 :=
  pock_of 27059992801861 4020 2 45 [(738977, 1), (9109, 1)]
    ⟨extraTen738977, extraTen9109, trivial⟩ (by decide +kernel)
private theorem extraTen37169279654389 : Nat.Prime 37169279654389 :=
  pock_of 37169279654389 1295196 2 46 [(28697803, 1)]
    ⟨extraTen28697803, trivial⟩ (by decide +kernel)
private theorem extraTen37802517468739 : Nat.Prime 37802517468739 :=
  pock_of 37802517468739 66 2 46 [(572765416193, 1)]
    ⟨extraTen572765416193, trivial⟩ (by decide +kernel)
private theorem extraTen38653715032033 : Nat.Prime 38653715032033 :=
  pock_of 38653715032033 96 2 46 [(402642864917, 1)]
    ⟨extraTen402642864917, trivial⟩ (by decide +kernel)
private theorem extraTen47967509597083 : Nat.Prime 47967509597083 :=
  pock_of 47967509597083 1146 2 46 [(41856465617, 1)]
    ⟨extraTen41856465617, trivial⟩ (by decide +kernel)
private theorem extraTen51222041744603 : Nat.Prime 51222041744603 :=
  pock_of 51222041744603 58 2 46 [(883138650769, 1)]
    ⟨extraTen883138650769, trivial⟩ (by decide +kernel)
private theorem extraTen51942142483141 : Nat.Prime 51942142483141 :=
  pock_of 51942142483141 453180 2 46 [(47777, 1), (2399, 1)]
    ⟨extraTen47777, extraTen2399, trivial⟩ (by decide +kernel)
private theorem extraTen53112870285869 : Nat.Prime 53112870285869 :=
  pock_of 53112870285869 272612 2 46 [(24547, 1), (7937, 1)]
    ⟨extraTen24547, extraTen7937, trivial⟩ (by decide +kernel)
private theorem extraTen72078178759021 : Nat.Prime 72078178759021 :=
  pock_of 72078178759021 26460 2 47 [(2724043037, 1)]
    ⟨extraTen2724043037, trivial⟩ (by decide +kernel)
private theorem extraTen90955997072327 : Nat.Prime 90955997072327 :=
  pock_of 90955997072327 46 2 47 [(1923169, 1), (1028149, 1)]
    ⟨extraTen1923169, extraTen1028149, trivial⟩ (by decide +kernel)
private theorem extraTen105151101546397 : Nat.Prime 105151101546397 :=
  pock_of 105151101546397 348 2 47 [(302158337777, 1)]
    ⟨extraTen302158337777, trivial⟩ (by decide +kernel)
private theorem extraTen109091878464521 : Nat.Prime 109091878464521 :=
  pock_of 109091878464521 280 2 47 [(5005381, 1), (77839, 1)]
    ⟨extraTen5005381, extraTen77839, trivial⟩ (by decide +kernel)
private theorem extraTen114635144923909 : Nat.Prime 114635144923909 :=
  pock_of 114635144923909 84 2 47 [(1364704106237, 1)]
    ⟨extraTen1364704106237, trivial⟩ (by decide +kernel)
private theorem extraTen119992081455319 : Nat.Prime 119992081455319 :=
  pock_of 119992081455319 727698 2 47 [(164892691, 1)]
    ⟨extraTen164892691, trivial⟩ (by decide +kernel)
private theorem extraTen144436525415443 : Nat.Prime 144436525415443 :=
  pock_of 144436525415443 4895514 2 48 [(29503853, 1)]
    ⟨extraTen29503853, trivial⟩ (by decide +kernel)
private theorem extraTen168434085820849 : Nat.Prime 168434085820849 :=
  pock_of 168434085820849 664176 3 48 [(16193, 1), (15661, 1)]
    ⟨extraTen16193, extraTen15661, trivial⟩ (by decide +kernel)
private theorem extraTen180415035174889 : Nat.Prime 180415035174889 :=
  pock_of 180415035174889 500328 2 48 [(360593521, 1)]
    ⟨extraTen360593521, trivial⟩ (by decide +kernel)
private theorem extraTen188353365326713 : Nat.Prime 188353365326713 :=
  pock_of 188353365326713 216 2 48 [(872006320957, 1)]
    ⟨extraTen872006320957, trivial⟩ (by decide +kernel)
private theorem extraTen188449018642333 : Nat.Prime 188449018642333 :=
  pock_of 188449018642333 4788 2 48 [(39358608739, 1)]
    ⟨extraTen39358608739, trivial⟩ (by decide +kernel)
private theorem extraTen195748758767437 : Nat.Prime 195748758767437 :=
  pock_of 195748758767437 6473796 2 48 [(30237091, 1)]
    ⟨extraTen30237091, trivial⟩ (by decide +kernel)
private theorem extraTen206602821134009 : Nat.Prime 206602821134009 :=
  pock_of 206602821134009 3325192 2 48 [(62132599, 1)]
    ⟨extraTen62132599, trivial⟩ (by decide +kernel)
private theorem extraTen218844570055711 : Nat.Prime 218844570055711 :=
  pock_of 218844570055711 13110 2 48 [(423991, 1), (39371, 1)]
    ⟨extraTen423991, extraTen39371, trivial⟩ (by decide +kernel)
private theorem extraTen235409494964519 : Nat.Prime 235409494964519 :=
  pock_of 235409494964519 573818 2 48 [(410251151, 1)]
    ⟨extraTen410251151, trivial⟩ (by decide +kernel)
private theorem extraTen274213858833569 : Nat.Prime 274213858833569 :=
  pock_of 274213858833569 93472 2 48 [(525649, 1), (5581, 1)]
    ⟨extraTen525649, extraTen5581, trivial⟩ (by decide +kernel)
private theorem extraTen434946849638269 : Nat.Prime 434946849638269 :=
  pock_of 434946849638269 132 2 49 [(3295051891199, 1)]
    ⟨extraTen3295051891199, trivial⟩ (by decide +kernel)
private theorem extraTen439465587399539 : Nat.Prime 439465587399539 :=
  pock_of 439465587399539 2758 2 49 [(159342127411, 1)]
    ⟨extraTen159342127411, trivial⟩ (by decide +kernel)
private theorem extraTen516447665308153 : Nat.Prime 516447665308153 :=
  pock_of 516447665308153 43128 2 49 [(11974765009, 1)]
    ⟨extraTen11974765009, trivial⟩ (by decide +kernel)
private theorem extraTen613471433780339 : Nat.Prime 613471433780339 :=
  pock_of 613471433780339 658 2 50 [(13480147, 1), (69163, 1)]
    ⟨extraTen13480147, extraTen69163, trivial⟩ (by decide +kernel)
private theorem extraTen1049450347964387 : Nat.Prime 1049450347964387 :=
  pock_of 1049450347964387 725906 2 50 [(1445711081, 1)]
    ⟨extraTen1445711081, trivial⟩ (by decide +kernel)
private theorem extraTen1143290228161321 : Nat.Prime 1143290228161321 :=
  pock_of 1143290228161321 1054440 2 51 [(1084262953, 1)]
    ⟨extraTen1084262953, trivial⟩ (by decide +kernel)
private theorem extraTen1297407217662379 : Nat.Prime 1297407217662379 :=
  pock_of 1297407217662379 18 2 51 [(72078178759021, 1)]
    ⟨extraTen72078178759021, trivial⟩ (by decide +kernel)
private theorem extraTen1310900665879421 : Nat.Prime 1310900665879421 :=
  pock_of 1310900665879421 5000380 2 51 [(262160209, 1)]
    ⟨extraTen262160209, trivial⟩ (by decide +kernel)
private theorem extraTen1448184834215099 : Nat.Prime 1448184834215099 :=
  pock_of 1448184834215099 21307846 2 51 [(67964863, 1)]
    ⟨extraTen67964863, trivial⟩ (by decide +kernel)
private theorem extraTen3263089108439141 : Nat.Prime 3263089108439141 :=
  pock_of 3263089108439141 28393580 2 52 [(114923483, 1)]
    ⟨extraTen114923483, trivial⟩ (by decide +kernel)
private theorem extraTen3719510678647097 : Nat.Prime 3719510678647097 :=
  pock_of 3719510678647097 20346904 2 52 [(182804749, 1)]
    ⟨extraTen182804749, trivial⟩ (by decide +kernel)
private theorem extraTen4121253249196207 : Nat.Prime 4121253249196207 :=
  pock_of 4121253249196207 1194 2 52 [(3451635887099, 1)]
    ⟨extraTen3451635887099, trivial⟩ (by decide +kernel)
private theorem extraTen5404149049955561 : Nat.Prime 5404149049955561 :=
  pock_of 5404149049955561 45160 2 53 [(119666719441, 1)]
    ⟨extraTen119666719441, trivial⟩ (by decide +kernel)
private theorem extraTen6483388524044057 : Nat.Prime 6483388524044057 :=
  pock_of 6483388524044057 6056 2 53 [(1070572741751, 1)]
    ⟨extraTen1070572741751, trivial⟩ (by decide +kernel)
private theorem extraTen8111309451846641 : Nat.Prime 8111309451846641 :=
  pock_of 8111309451846641 2451280 2 53 [(128291, 1), (25793, 1)]
    ⟨extraTen128291, extraTen25793, trivial⟩ (by decide +kernel)
private theorem extraTen8421128741771149 : Nat.Prime 8421128741771149 :=
  pock_of 8421128741771149 58708572 2 53 [(143439509, 1)]
    ⟨extraTen143439509, trivial⟩ (by decide +kernel)
private theorem extraTen8447100712364371 : Nat.Prime 8447100712364371 :=
  pock_of 8447100712364371 210 2 53 [(34156781, 1), (1177637, 1)]
    ⟨extraTen34156781, extraTen1177637, trivial⟩ (by decide +kernel)
private theorem extraTen9029723185611659 : Nat.Prime 9029723185611659 :=
  pock_of 9029723185611659 2186 2 54 [(7464731, 1), (553363, 1)]
    ⟨extraTen7464731, extraTen553363, trivial⟩ (by decide +kernel)
private theorem extraTen9243081088796207 : Nat.Prime 9243081088796207 :=
  pock_of 9243081088796207 41878 2 54 [(220714482277, 1)]
    ⟨extraTen220714482277, trivial⟩ (by decide +kernel)
private theorem extraTen12375752136761179 : Nat.Prime 12375752136761179 :=
  pock_of 12375752136761179 71874 2 54 [(172186773197, 1)]
    ⟨extraTen172186773197, trivial⟩ (by decide +kernel)
private theorem extraTen12395063695997803 : Nat.Prime 12395063695997803 :=
  pock_of 12395063695997803 659874 2 54 [(2159327, 1), (8699, 1)]
    ⟨extraTen2159327, extraTen8699, trivial⟩ (by decide +kernel)
private theorem extraTen14822881313892979 : Nat.Prime 14822881313892979 :=
  pock_of 14822881313892979 1434 2 54 [(22465747, 1), (460111, 1)]
    ⟨extraTen22465747, extraTen460111, trivial⟩ (by decide +kernel)
private theorem extraTen34083417312864947 : Nat.Prime 34083417312864947 :=
  pock_of 34083417312864947 26 2 55 [(1310900665879421, 1)]
    ⟨extraTen1310900665879421, trivial⟩ (by decide +kernel)
private theorem extraTen38642542845746663 : Nat.Prime 38642542845746663 :=
  pock_of 38642542845746663 51878482 2 56 [(744866491, 1)]
    ⟨extraTen744866491, trivial⟩ (by decide +kernel)
private theorem extraTen41113485425223749 : Nat.Prime 41113485425223749 :=
  pock_of 41113485425223749 22052 2 56 [(1864388056649, 1)]
    ⟨extraTen1864388056649, trivial⟩ (by decide +kernel)
private theorem extraTen44581062186197401 : Nat.Prime 44581062186197401 :=
  pock_of 44581062186197401 18809400 2 56 [(2370148021, 1)]
    ⟨extraTen2370148021, trivial⟩ (by decide +kernel)
private theorem extraTen45008803679780651 : Nat.Prime 45008803679780651 :=
  pock_of 45008803679780651 8163850 2 56 [(14780653, 1), (373, 1)]
    ⟨extraTen14780653, extraTen373, trivial⟩ (by decide +kernel)
private theorem extraTen47416513402195601 : Nat.Prime 47416513402195601 :=
  pock_of 47416513402195601 19120400 2 56 [(152393, 1), (16273, 1)]
    ⟨extraTen152393, extraTen16273, trivial⟩ (by decide +kernel)
private theorem extraTen53531740710344629 : Nat.Prime 53531740710344629 :=
  pock_of 53531740710344629 1116 2 56 [(47967509597083, 1)]
    ⟨extraTen47967509597083, trivial⟩ (by decide +kernel)
private theorem extraTen54294344049046663 : Nat.Prime 54294344049046663 :=
  pock_of 54294344049046663 198 2 56 [(274213858833569, 1)]
    ⟨extraTen274213858833569, trivial⟩ (by decide +kernel)
private theorem extraTen84471007123643711 : Nat.Prime 84471007123643711 :=
  pock_of 84471007123643711 10 2 57 [(8447100712364371, 1)]
    ⟨extraTen8447100712364371, trivial⟩ (by decide +kernel)
private theorem extraTen132639011168033779 : Nat.Prime 132639011168033779 :=
  pock_of 132639011168033779 642 2 57 [(206602821134009, 1)]
    ⟨extraTen206602821134009, trivial⟩ (by decide +kernel)
private theorem extraTen148509025641134149 : Nat.Prime 148509025641134149 :=
  pock_of 148509025641134149 12 2 58 [(12375752136761179, 1)]
    ⟨extraTen12375752136761179, trivial⟩ (by decide +kernel)
private theorem extraTen168942014247287423 : Nat.Prime 168942014247287423 :=
  pock_of 168942014247287423 2 2 58 [(84471007123643711, 1)]
    ⟨extraTen84471007123643711, trivial⟩ (by decide +kernel)
private theorem extraTen169571626806830167 : Nat.Prime 169571626806830167 :=
  pock_of 169571626806830167 125742762 2 58 [(1348559743, 1)]
    ⟨extraTen1348559743, trivial⟩ (by decide +kernel)
private theorem extraTen219974503780354777 : Nat.Prime 219974503780354777 :=
  pock_of 219974503780354777 26428344 2 58 [(7393, 1), (2687, 1), (419, 1)]
    ⟨extraTen7393, extraTen2687, extraTen419, trivial⟩ (by decide +kernel)
private theorem extraTen514601075709020317 : Nat.Prime 514601075709020317 :=
  pock_of 514601075709020317 7129956 2 59 [(72174509311, 1)]
    ⟨extraTen72174509311, trivial⟩ (by decide +kernel)
private theorem extraTen948664404089150657 : Nat.Prime 948664404089150657 :=
  pock_of 948664404089150657 64 2 60 [(14822881313892979, 1)]
    ⟨extraTen14822881313892979, trivial⟩ (by decide +kernel)
private theorem extraTen1392542208042011209 : Nat.Prime 1392542208042011209 :=
  pock_of 1392542208042011209 176904 2 61 [(7871739519977, 1)]
    ⟨extraTen7871739519977, trivial⟩ (by decide +kernel)
private theorem extraTen1869533805437661607 : Nat.Prime 1869533805437661607 :=
  pock_of 1869533805437661607 3733662 2 61 [(500723902013, 1)]
    ⟨extraTen500723902013, trivial⟩ (by decide +kernel)
private theorem extraTen2132616588238256089 : Nat.Prime 2132616588238256089 :=
  pock_of 2132616588238256089 347186856 2 61 [(6142561423, 1)]
    ⟨extraTen6142561423, trivial⟩ (by decide +kernel)
private theorem extraTen2358879434302210717 : Nat.Prime 2358879434302210717 :=
  pock_of 2358879434302210717 46597044 2 62 [(241049, 1), (210011, 1)]
    ⟨extraTen241049, extraTen210011, trivial⟩ (by decide +kernel)
private theorem extraTen2483711752092436273 : Nat.Prime 2483711752092436273 :=
  pock_of 2483711752092436273 245991504 2 62 [(10096737943, 1)]
    ⟨extraTen10096737943, trivial⟩ (by decide +kernel)
private theorem extraTen4382485688481880477 : Nat.Prime 4382485688481880477 :=
  pock_of 4382485688481880477 18764844 2 62 [(59593691, 1), (3919, 1)]
    ⟨extraTen59593691, extraTen3919, trivial⟩ (by decide +kernel)
private theorem extraTen4710883168879506001 : Nat.Prime 4710883168879506001 :=
  pock_of 4710883168879506001 30258000 3 63 [(842887, 1), (184711, 1)]
    ⟨extraTen842887, extraTen184711, trivial⟩ (by decide +kernel)
private theorem extraTen12254213824961188411 : Nat.Prime 12254213824961188411 :=
  pock_of 12254213824961188411 971190 2 64 [(12617730644839, 1)]
    ⟨extraTen12617730644839, trivial⟩ (by decide +kernel)
private theorem extraTen14153276605813264303 : Nat.Prime 14153276605813264303 :=
  pock_of 14153276605813264303 6 2 64 [(2358879434302210717, 1)]
    ⟨extraTen2358879434302210717, trivial⟩ (by decide +kernel)
private theorem extraTen14189089642670811181 : Nat.Prime 14189089642670811181 :=
  pock_of 14189089642670811181 134940 2 64 [(105151101546397, 1)]
    ⟨extraTen105151101546397, trivial⟩ (by decide +kernel)
private theorem extraTen18093927039368350337 : Nat.Prime 18093927039368350337 :=
  pock_of 18093927039368350337 729472 3 64 [(44701249, 1), (554887, 1)]
    ⟨extraTen44701249, extraTen554887, trivial⟩ (by decide +kernel)
private theorem extraTen21979146016022698891 : Nat.Prime 21979146016022698891 :=
  pock_of 21979146016022698891 2610 2 65 [(8421128741771149, 1)]
    ⟨extraTen8421128741771149, trivial⟩ (by decide +kernel)
private theorem extraTen25394524415842506913 : Nat.Prime 25394524415842506913 :=
  pock_of 25394524415842506913 4144608 3 65 [(6127123340939, 1)]
    ⟨extraTen6127123340939, trivial⟩ (by decide +kernel)
private theorem extraTen32871186029052837857 : Nat.Prime 32871186029052837857 :=
  pock_of 32871186029052837857 4949984 3 65 [(31722973, 1), (209333, 1)]
    ⟨extraTen31722973, extraTen209333, trivial⟩ (by decide +kernel)
private theorem extraTen43226490359557706629 : Nat.Prime 43226490359557706629 :=
  pock_of 43226490359557706629 84 2 66 [(514601075709020317, 1)]
    ⟨extraTen514601075709020317, trivial⟩ (by decide +kernel)
private theorem extraTen47970133603445383501 : Nat.Prime 47970133603445383501 :=
  pock_of 47970133603445383501 3761629500 3 66 [(12752487613, 1)]
    ⟨extraTen12752487613, trivial⟩ (by decide +kernel)
private theorem extraTen67221155606245628291 : Nat.Prime 67221155606245628291 :=
  pock_of 67221155606245628291 7025090 2 66 [(77624749, 1), (123269, 1)]
    ⟨extraTen77624749, extraTen123269, trivial⟩ (by decide +kernel)
private theorem extraTen67561191966945869909 : Nat.Prime 67561191966945869909 :=
  pock_of 67561191966945869909 18164 2 66 [(3719510678647097, 1)]
    ⟨extraTen3719510678647097, trivial⟩ (by decide +kernel)
private theorem extraTen75233667462026213617 : Nat.Prime 75233667462026213617 :=
  pock_of 75233667462026213617 273386064 2 67 [(275192035619, 1)]
    ⟨extraTen275192035619, trivial⟩ (by decide +kernel)
private theorem extraTen94291866932171243501 : Nat.Prime 94291866932171243501 :=
  pock_of 94291866932171243501 3063500 3 67 [(19192897, 1), (1603673, 1)]
    ⟨extraTen19192897, extraTen1603673, trivial⟩ (by decide +kernel)
private theorem extraTen180994500674494909151 : Nat.Prime 180994500674494909151 :=
  pock_of 180994500674494909151 8903650 2 68 [(20328123935071, 1)]
    ⟨extraTen20328123935071, trivial⟩ (by decide +kernel)
private theorem extraTen243039394706896008911 : Nat.Prime 243039394706896008911 :=
  pock_of 243039394706896008911 130 2 68 [(1869533805437661607, 1)]
    ⟨extraTen1869533805437661607, trivial⟩ (by decide +kernel)
private theorem extraTen734514437363434709147 : Nat.Prime 734514437363434709147 :=
  pock_of 734514437363434709147 185643062 2 70 [(3956595142583, 1)]
    ⟨extraTen3956595142583, trivial⟩ (by decide +kernel)
private theorem extraTen1104241798721498452291 : Nat.Prime 1104241798721498452291 :=
  pock_of 1104241798721498452291 9835722270 2 70 [(112268501327, 1)]
    ⟨extraTen112268501327, trivial⟩ (by decide +kernel)
private theorem extraTen2567116593690176996441 : Nat.Prime 2567116593690176996441 :=
  pock_of 2567116593690176996441 28223720 2 72 [(90955997072327, 1)]
    ⟨extraTen90955997072327, trivial⟩ (by decide +kernel)
private theorem extraTen2908583487240515402687 : Nat.Prime 2908583487240515402687 :=
  pock_of 2908583487240515402687 206 2 72 [(6325213073, 1), (2232231097, 1)]
    ⟨extraTen6325213073, extraTen2232231097, trivial⟩ (by decide +kernel)
private theorem extraTen3088888502468305782559 : Nat.Prime 3088888502468305782559 :=
  pock_of 3088888502468305782559 57702 2 72 [(53531740710344629, 1)]
    ⟨extraTen53531740710344629, trivial⟩ (by decide +kernel)
private theorem extraTen3508428556083287152033 : Nat.Prime 3508428556083287152033 :=
  pock_of 3508428556083287152033 85424928 3 72 [(15751691, 1), (2607359, 1)]
    ⟨extraTen15751691, extraTen2607359, trivial⟩ (by decide +kernel)
private theorem extraTen4373689270176379261201 : Nat.Prime 4373689270176379261201 :=
  pock_of 4373689270176379261201 4167600 3 72 [(1049450347964387, 1)]
    ⟨extraTen1049450347964387, trivial⟩ (by decide +kernel)
private theorem extraTen5519485418336288303251 : Nat.Prime 5519485418336288303251 :=
  pock_of 5519485418336288303251 134250 3 73 [(41113485425223749, 1)]
    ⟨extraTen41113485425223749, trivial⟩ (by decide +kernel)
private theorem extraTen5770338946481798744593 : Nat.Prime 5770338946481798744593 :=
  pock_of 5770338946481798744593 13266768 3 73 [(434946849638269, 1)]
    ⟨extraTen434946849638269, trivial⟩ (by decide +kernel)
private theorem extraTen9069145208822883441487 : Nat.Prime 9069145208822883441487 :=
  pock_of 9069145208822883441487 53682 2 73 [(168942014247287423, 1)]
    ⟨extraTen168942014247287423, trivial⟩ (by decide +kernel)
private theorem extraTen20528439005046674987321 : Nat.Prime 20528439005046674987321 :=
  pock_of 20528439005046674987321 6606564440 2 75 [(5105341, 1), (608633, 1)]
    ⟨extraTen5105341, extraTen608633, trivial⟩ (by decide +kernel)
private theorem extraTen26700452143885038810653 : Nat.Prime 26700452143885038810653 :=
  pock_of 26700452143885038810653 4940732 2 75 [(5404149049955561, 1)]
    ⟨extraTen5404149049955561, trivial⟩ (by decide +kernel)
private theorem extraTen28424558536929345188527 : Nat.Prime 28424558536929345188527 :=
  pock_of 28424558536929345188527 3092802 2 75 [(780581149, 1), (11773987, 1)]
    ⟨extraTen780581149, extraTen11773987, trivial⟩ (by decide +kernel)
private theorem extraTen29449325538410600473831 : Nat.Prime 29449325538410600473831 :=
  pock_of 29449325538410600473831 262824390 2 75 [(712832573, 1), (157189, 1)]
    ⟨extraTen712832573, extraTen157189, trivial⟩ (by decide +kernel)
private theorem extraTen50795122741188928805387 : Nat.Prime 50795122741188928805387 :=
  pock_of 50795122741188928805387 46 2 76 [(1104241798721498452291, 1)]
    ⟨extraTen1104241798721498452291, trivial⟩ (by decide +kernel)
private theorem extraTen73211406582817365505717 : Nat.Prime 73211406582817365505717 :=
  pock_of 73211406582817365505717 97836 2 76 [(7880124799, 1), (94961369, 1)]
    ⟨extraTen7880124799, extraTen94961369, trivial⟩ (by decide +kernel)
private theorem extraTen74922425215946565875713 : Nat.Prime 74922425215946565875713 :=
  pock_of 74922425215946565875713 2340864 2 76 [(146407604003, 1), (218611, 1)]
    ⟨extraTen146407604003, extraTen218611, trivial⟩ (by decide +kernel)
private theorem extraTen79778881726281213651073 : Nat.Prime 79778881726281213651073 :=
  pock_of 79778881726281213651073 84096 3 77 [(948664404089150657, 1)]
    ⟨extraTen948664404089150657, trivial⟩ (by decide +kernel)
private theorem extraTen130530323901899210670077 : Nat.Prime 130530323901899210670077 :=
  pock_of 130530323901899210670077 604 3 77 [(17142571871, 1), (12606615239, 1)]
    ⟨extraTen17142571871, extraTen12606615239, trivial⟩ (by decide +kernel)
private theorem extraTen161570233917996756046751 : Nat.Prime 161570233917996756046751 :=
  pock_of 161570233917996756046751 9687235750 2 78 [(17161759, 1), (971851, 1)]
    ⟨extraTen17161759, extraTen971851, trivial⟩ (by decide +kernel)
private theorem extraTen241967544777204669149479 : Nat.Prime 241967544777204669149479 :=
  pock_of 241967544777204669149479 2218016118 2 78 [(109091878464521, 1)]
    ⟨extraTen109091878464521, trivial⟩ (by decide +kernel)
private theorem extraTen1051271418580174672049443 : Nat.Prime 1051271418580174672049443 :=
  pock_of 1051271418580174672049443 2392158678 2 80 [(439465587399539, 1)]
    ⟨extraTen439465587399539, trivial⟩ (by decide +kernel)
private theorem extraTen1255310220093339997182611 : Nat.Prime 1255310220093339997182611 :=
  pock_of 1255310220093339997182611 33772788490 2 81 [(37169279654389, 1)]
    ⟨extraTen37169279654389, trivial⟩ (by decide +kernel)
private theorem extraTen1425343275103126327372769 : Nat.Prime 1425343275103126327372769 :=
  pock_of 1425343275103126327372769 6479584 3 81 [(219974503780354777, 1)]
    ⟨extraTen219974503780354777, trivial⟩ (by decide +kernel)
private theorem extraTen2427114707434268120926259 : Nat.Prime 2427114707434268120926259 :=
  pock_of 2427114707434268120926259 71211014 2 82 [(34083417312864947, 1)]
    ⟨extraTen34083417312864947, trivial⟩ (by decide +kernel)
private theorem extraTen3603816961810489712408333 : Nat.Prime 3603816961810489712408333 :=
  pock_of 3603816961810489712408333 49091332 2 82 [(10385473081, 1), (7068571, 1)]
    ⟨extraTen10385473081, extraTen7068571, trivial⟩ (by decide +kernel)
private theorem extraTen6496931962870097115963241 : Nat.Prime 6496931962870097115963241 :=
  pock_of 6496931962870097115963241 2291301611640 2 83 [(2835476538691, 1)]
    ⟨extraTen2835476538691, trivial⟩ (by decide +kernel)
private theorem extraTen6542463879821190980177083 : Nat.Prime 6542463879821190980177083 :=
  pock_of 6542463879821190980177083 1492866 2 83 [(4382485688481880477, 1)]
    ⟨extraTen4382485688481880477, trivial⟩ (by decide +kernel)
private theorem extraTen24542992737052114449587327 : Nat.Prime 24542992737052114449587327 :=
  pock_of 24542992737052114449587327 427383874 2 85 [(444581196271, 1), (129169, 1)]
    ⟨extraTen444581196271, extraTen129169, trivial⟩ (by decide +kernel)
private theorem extraTen45043713855828442529396147 : Nat.Prime 45043713855828442529396147 :=
  pock_of 45043713855828442529396147 5652022723354 2 86 [(7969485626749, 1)]
    ⟨extraTen7969485626749, trivial⟩ (by decide +kernel)
private theorem extraTen143934205356066201563895827 : Nat.Prime 143934205356066201563895827 :=
  pock_of 143934205356066201563895827 22 2 87 [(6542463879821190980177083, 1)]
    ⟨extraTen6542463879821190980177083, trivial⟩ (by decide +kernel)
private theorem extraTen206875670104957744917147613 : Nat.Prime 206875670104957744917147613 :=
  pock_of 206875670104957744917147613 14616804 3 88 [(14153276605813264303, 1)]
    ⟨extraTen14153276605813264303, trivial⟩ (by decide +kernel)
private theorem extraTen266237335768145697199958069 : Nat.Prime 266237335768145697199958069 :=
  pock_of 266237335768145697199958069 41064535124 2 88 [(6483388524044057, 1)]
    ⟨extraTen6483388524044057, trivial⟩ (by decide +kernel)
private theorem extraTen269118341650988467143660787 : Nat.Prime 269118341650988467143660787 :=
  pock_of 269118341650988467143660787 53559717126 2 88 [(1134670217, 1), (4428283, 1)]
    ⟨extraTen1134670217, extraTen4428283, trivial⟩ (by decide +kernel)
private theorem extraTen347464358599420020835395247 : Nat.Prime 347464358599420020835395247 :=
  pock_of 347464358599420020835395247 16926 2 89 [(20528439005046674987321, 1)]
    ⟨extraTen20528439005046674987321, trivial⟩ (by decide +kernel)
private theorem extraTen3333234825331304747175314879 : Nat.Prime 3333234825331304747175314879 :=
  pock_of 3333234825331304747175314879 74 2 92 [(45043713855828442529396147, 1)]
    ⟨extraTen45043713855828442529396147, trivial⟩ (by decide +kernel)
private theorem extraTen17547835073985096343806660481 : Nat.Prime 17547835073985096343806660481 :=
  pock_of 17547835073985096343806660481 1486252356480 3 94 [(33137243899, 1), (356299, 1)]
    ⟨extraTen33137243899, extraTen356299, trivial⟩ (by decide +kernel)
private theorem extraTen18456797070699804965979155623 : Nat.Prime 18456797070699804965979155623 :=
  pock_of 18456797070699804965979155623 180246 2 94 [(826862118259, 1), (123839048323, 1)]
    ⟨extraTen826862118259, extraTen123839048323, trivial⟩ (by decide +kernel)
private theorem extraTen35695338233523972669330604417 : Nat.Prime 35695338233523972669330604417 :=
  pock_of 35695338233523972669330604417 125568 3 95 [(26237945626271, 1), (10834345897, 1)]
    ⟨extraTen26237945626271, extraTen10834345897, trivial⟩ (by decide +kernel)
private theorem extraTen40348680059713676155121565589 : Nat.Prime 40348680059713676155121565589 :=
  pock_of 40348680059713676155121565589 1644 2 96 [(24542992737052114449587327, 1)]
    ⟨extraTen24542992737052114449587327, trivial⟩ (by decide +kernel)
private theorem extraTen48432859349712180667538561609 : Nat.Prime 48432859349712180667538561609 :=
  pock_of 48432859349712180667538561609 3413387368 2 96 [(14189089642670811181, 1)]
    ⟨extraTen14189089642670811181, trivial⟩ (by decide +kernel)
private theorem extraTen72348929868891011654068445743 : Nat.Prime 72348929868891011654068445743 :=
  pock_of 72348929868891011654068445743 6 2 96 [(235409494964519, 1), (51222041744603, 1)]
    ⟨extraTen235409494964519, extraTen51222041744603, trivial⟩ (by decide +kernel)
private theorem extraTen77764617112817456421627629713 : Nat.Prime 77764617112817456421627629713 :=
  pock_of 77764617112817456421627629713 27825329136 3 96 [(13164564773, 1), (212292779, 1)]
    ⟨extraTen13164564773, extraTen212292779, trivial⟩ (by decide +kernel)
private theorem extraTen82280195167144119832390568177 : Nat.Prime 82280195167144119832390568177 :=
  pock_of 82280195167144119832390568177 647975536 3 97 [(218844570055711, 1), (580231, 1)]
    ⟨extraTen218844570055711, extraTen580231, trivial⟩ (by decide +kernel)
private theorem extraTen120283659772091881403854139623 : Nat.Prime 120283659772091881403854139623 :=
  pock_of 120283659772091881403854139623 1780366158 2 97 [(67561191966945869909, 1)]
    ⟨extraTen67561191966945869909, trivial⟩ (by decide +kernel)
private theorem extraTen242119958550901823461310734391 : Nat.Prime 242119958550901823461310734391 :=
  pock_of 242119958550901823461310734391 3529372510 2 98 [(426491518463, 1), (160850603, 1)]
    ⟨extraTen426491518463, extraTen160850603, trivial⟩ (by decide +kernel)
private theorem extraTen298470882306659584780790676517 : Nat.Prime 298470882306659584780790676517 :=
  pock_of 298470882306659584780790676517 474768204 2 98 [(238579752347, 1), (2635037257, 1)]
    ⟨extraTen238579752347, extraTen2635037257, trivial⟩ (by decide +kernel)
private theorem extraTen303700019049865887721570383317 : Nat.Prime 303700019049865887721570383317 :=
  pock_of 303700019049865887721570383317 110317908316 2 98 [(180415035174889, 1), (15259, 1)]
    ⟨extraTen180415035174889, extraTen15259, trivial⟩ (by decide +kernel)
private theorem extraTen1193883529226638339123162706069 : Nat.Prime 1193883529226638339123162706069 :=
  pock_of 1193883529226638339123162706069 4 2 100 [(298470882306659584780790676517, 1)]
    ⟨extraTen298470882306659584780790676517, trivial⟩ (by decide +kernel)
private theorem extraTen4151648485371121641522947831249 : Nat.Prime 4151648485371121641522947831249 :=
  pock_of 4151648485371121641522947831249 4592 2 102 [(188449018642333, 1), (4797608614943, 1)]
    ⟨extraTen188449018642333, extraTen4797608614943, trivial⟩ (by decide +kernel)
private theorem extraTen7412717660801363096437645601377 : Nat.Prime 7412717660801363096437645601377 :=
  pock_of 7412717660801363096437645601377 64199931744 2 103 [(38653715032033, 1), (2987113, 1)]
    ⟨extraTen38653715032033, extraTen2987113, trivial⟩ (by decide +kernel)
private theorem extraTen17631969887860014158574508770817 : Nat.Prime 17631969887860014158574508770817 :=
  pock_of 17631969887860014158574508770817 2366976 3 104 [(24725906134487, 1), (301269221243, 1)]
    ⟨extraTen24725906134487, extraTen301269221243, trivial⟩ (by decide +kernel)
private theorem extraTen248411481702484405280107514962673 : Nat.Prime 248411481702484405280107514962673 :=
  pock_of 248411481702484405280107514962673 6168752 2 108 [(195748758767437, 1), (205719441953, 1)]
    ⟨extraTen195748758767437, extraTen205719441953, trivial⟩ (by decide +kernel)
private theorem extraTen406716369713635222935883841065321 : Nat.Prime 406716369713635222935883841065321 :=
  pock_of 406716369713635222935883841065321 2980555665240 2 109 [(8111309451846641, 1), (16823, 1)]
    ⟨extraTen8111309451846641, extraTen16823, trivial⟩ (by decide +kernel)
private theorem extraTen1151524422482295553314574782122753 : Nat.Prime 1151524422482295553314574782122753 :=
  pock_of 1151524422482295553314574782122753 17130387183872 2 110 [(67221155606245628291, 1)]
    ⟨extraTen67221155606245628291, trivial⟩ (by decide +kernel)
private theorem extraTen4015437153292634231779389251064917 : Nat.Prime 4015437153292634231779389251064917 :=
  pock_of 4015437153292634231779389251064917 3097732 2 112 [(119992081455319, 1), (10802801697427, 1)]
    ⟨extraTen119992081455319, extraTen10802801697427, trivial⟩ (by decide +kernel)
private theorem extraTen6196333979234679466021864314534473 : Nat.Prime 6196333979234679466021864314534473 :=
  pock_of 6196333979234679466021864314534473 25592 3 113 [(242119958550901823461310734391, 1)]
    ⟨extraTen242119958550901823461310734391, trivial⟩ (by decide +kernel)
private theorem extraTen22267324975555118037241283257146989 : Nat.Prime 22267324975555118037241283257146989 :=
  pock_of 22267324975555118037241283257146989 8674060629068 2 115 [(2567116593690176996441, 1)]
    ⟨extraTen2567116593690176996441, trivial⟩ (by decide +kernel)
private theorem extraTen33803203708913089579238660220728641 : Nat.Prime 33803203708913089579238660220728641 :=
  pock_of 33803203708913089579238660220728641 2758496317410240 3 115 [(12254213824961188411, 1)]
    ⟨extraTen12254213824961188411, trivial⟩ (by decide +kernel)
private theorem extraTen267207899706661416446895399085763869 : Nat.Prime 267207899706661416446895399085763869 :=
  pock_of 267207899706661416446895399085763869 12 2 118 [(22267324975555118037241283257146989, 1)]
    ⟨extraTen22267324975555118037241283257146989, trivial⟩ (by decide +kernel)
private theorem extraTen335631827046798245410603730138717057 : Nat.Prime 335631827046798245410603730138717057 :=
  pock_of 335631827046798245410603730138717057 263918172858752 3 119 [(37802517468739, 1), (33641327, 1)]
    ⟨extraTen37802517468739, extraTen33641327, trivial⟩ (by decide +kernel)
private theorem extraTen363408425861746508790313639089881017 : Nat.Prime 363408425861746508790313639089881017 :=
  pock_of 363408425861746508790313639089881017 289496906856 3 119 [(1255310220093339997182611, 1)]
    ⟨extraTen1255310220093339997182611, trivial⟩ (by decide +kernel)
private theorem extraTen576694829762330794568961139476826913 : Nat.Prime 576694829762330794568961139476826913 :=
  pock_of 576694829762330794568961139476826913 11353350452576 3 119 [(50795122741188928805387, 1)]
    ⟨extraTen50795122741188928805387, trivial⟩ (by decide +kernel)
private theorem extraTen921525707911840587390617330886362701 : Nat.Prime 921525707911840587390617330886362701 :=
  pock_of 921525707911840587390617330886362701 74506473861300 3 120 [(1448184834215099, 1), (8540621, 1)]
    ⟨extraTen1448184834215099, extraTen8540621, trivial⟩ (by decide +kernel)
private theorem extraTen1316290420908171460047295585884961457 : Nat.Prime 1316290420908171460047295585884961457 :=
  pock_of 1316290420908171460047295585884961457 656 2 120 [(45008803679780651, 1), (44581062186197401, 1)]
    ⟨extraTen45008803679780651, extraTen44581062186197401, trivial⟩ (by decide +kernel)
private theorem extraTen2734488127595793319170560907856266833 : Nat.Prime 2734488127595793319170560907856266833 :=
  pock_of 2734488127595793319170560907856266833 36497592272464 2 122 [(74922425215946565875713, 1)]
    ⟨extraTen74922425215946565875713, trivial⟩ (by decide +kernel)
private theorem extraTen8214796852906477415899530941807101361 : Nat.Prime 8214796852906477415899530941807101361 :=
  pock_of 8214796852906477415899530941807101361 6510452271440 3 123 [(9029723185611659, 1), (139736941, 1)]
    ⟨extraTen9029723185611659, extraTen139736941, trivial⟩ (by decide +kernel)
private theorem extraTen8806289643641483412983387861556412577 : Nat.Prime 8806289643641483412983387861556412577 :=
  pock_of 8806289643641483412983387861556412577 32722740448 3 123 [(269118341650988467143660787, 1)]
    ⟨extraTen269118341650988467143660787, trivial⟩ (by decide +kernel)
private theorem extraTen39154076560113610487929349028530941903 : Nat.Prime 39154076560113610487929349028530941903 :=
  pock_of 39154076560113610487929349028530941903 808419678 2 125 [(48432859349712180667538561609, 1)]
    ⟨extraTen48432859349712180667538561609, trivial⟩ (by decide +kernel)
private theorem extraTen63406006407727721042109834220642811713 : Nat.Prime 63406006407727721042109834220642811713 :=
  pock_of 63406006407727721042109834220642811713 182482044096 3 126 [(347464358599420020835395247, 1)]
    ⟨extraTen347464358599420020835395247, trivial⟩ (by decide +kernel)
private theorem extraTen189546985765489533095169829108497477761 : Nat.Prime 189546985765489533095169829108497477761 :=
  pock_of 189546985765489533095169829108497477761 18326394244480 3 128 [(188353365326713, 1), (54911900299, 1)]
    ⟨extraTen188353365326713, extraTen54911900299, trivial⟩ (by decide +kernel)
private theorem extraTen442593060923913234007268894869422114481 : Nat.Prime 442593060923913234007268894869422114481 :=
  pock_of 442593060923913234007268894869422114481 3473539324420077360 3 129 [(330069416879, 1), (386035367, 1)]
    ⟨extraTen330069416879, extraTen386035367, trivial⟩ (by decide +kernel)
private theorem extraTen584674976782819862320603205861926552561 : Nat.Prime 584674976782819862320603205861926552561 :=
  pock_of 584674976782819862320603205861926552561 33762490031760 2 129 [(53112870285869, 1), (326047043299, 1)]
    ⟨extraTen53112870285869, extraTen326047043299, trivial⟩ (by decide +kernel)
private theorem extraTen1058845473316292572241703041514628906301 : Nat.Prime 1058845473316292572241703041514628906301 :=
  pock_of 1058845473316292572241703041514628906301 317663029700 2 130 [(3333234825331304747175314879, 1)]
    ⟨extraTen3333234825331304747175314879, trivial⟩ (by decide +kernel)
private theorem extraTen15164972751718165538717288739219937057169 : Nat.Prime 15164972751718165538717288739219937057169 :=
  pock_of 15164972751718165538717288739219937057169 2789935952 3 134 [(47416513402195601, 1), (114635144923909, 1)]
    ⟨extraTen47416513402195601, extraTen114635144923909, trivial⟩ (by decide +kernel)
private theorem extraTen38320522201285908349556221477165822387499 : Nat.Prime 38320522201285908349556221477165822387499 :=
  pock_of 38320522201285908349556221477165822387499 6865761122 2 135 [(38642542845746663, 1), (144436525415443, 1)]
    ⟨extraTen38642542845746663, extraTen144436525415443, trivial⟩ (by decide +kernel)
private theorem extraTen137269268796458651362764395780997274669127 : Nat.Prime 137269268796458651362764395780997274669127 :=
  pock_of 137269268796458651362764395780997274669127 1061743507162118 2 137 [(2483711752092436273, 1), (52053809, 1)]
    ⟨extraTen2483711752092436273, extraTen52053809, trivial⟩ (by decide +kernel)
private theorem extraTen163603443575307332430047071855052284747907 : Nat.Prime 163603443575307332430047071855052284747907 :=
  pock_of 163603443575307332430047071855052284747907 402254386 2 137 [(406716369713635222935883841065321, 1)]
    ⟨extraTen406716369713635222935883841065321, trivial⟩ (by decide +kernel)
private theorem extraTen1057372046781162536274034354686893329625329 : Nat.Prime 1057372046781162536274034354686893329625329 :=
  pock_of 1057372046781162536274034354686893329625329 4512116331696 2 140 [(9243081088796207, 1), (25353082741699, 1)]
    ⟨extraTen9243081088796207, extraTen25353082741699, trivial⟩ (by decide +kernel)
private theorem extraTen4971141705173876156149290559555016352907777 : Nat.Prime 4971141705173876156149290559555016352907777 :=
  pock_of 4971141705173876156149290559555016352907777 16368592009728 3 142 [(303700019049865887721570383317, 1)]
    ⟨extraTen303700019049865887721570383317, trivial⟩ (by decide +kernel)
private theorem extraTen20988936657440586486151264256610222593863921 : Nat.Prime 20988936657440586486151264256610222593863921 :=
  pock_of 20988936657440586486151264256610222593863921 2613815425880929808720 3 144 [(673, 1), (577, 1), (433, 1), (257, 1), (241, 1), (109, 1), (97, 1), (73, 1), (37, 1), (3, 3)]
    ⟨extraTen673, extraTen577, extraTen433, extraTen257, extraTen241, extraTen109, extraTen97, extraTen73, extraTen37, extraTen3, trivial⟩ (by decide +kernel)
private theorem extraTen23623969993379158557066131313305487489116369 : Nat.Prime 23623969993379158557066131313305487489116369 :=
  pock_of 23623969993379158557066131313305487489116369 236543720751376 3 145 [(46327901531, 1), (2342622889, 1), (920230127, 1)]
    ⟨extraTen46327901531, extraTen2342622889, extraTen920230127, trivial⟩ (by decide +kernel)
private theorem extraTen30451166359550632216927539305088965009260883 : Nat.Prime 30451166359550632216927539305088965009260883 :=
  pock_of 30451166359550632216927539305088965009260883 25505977437578 2 145 [(1193883529226638339123162706069, 1)]
    ⟨extraTen1193883529226638339123162706069, trivial⟩ (by decide +kernel)
private theorem extraTen378321539354637595471013489406983903120592833 : Nat.Prime 378321539354637595471013489406983903120592833 :=
  pock_of 378321539354637595471013489406983903120592833 3145244666411584 3 149 [(120283659772091881403854139623, 1)]
    ⟨extraTen120283659772091881403854139623, trivial⟩ (by decide +kernel)
private theorem extraTen727000928260374160905203746096992788969189557 : Nat.Prime 727000928260374160905203746096992788969189557 :=
  pock_of 727000928260374160905203746096992788969189557 2196684 2 150 [(26700452143885038810653, 1), (12395063695997803, 1)]
    ⟨extraTen26700452143885038810653, extraTen12395063695997803, trivial⟩ (by decide +kernel)
private theorem extraTen1367423795137569629093068960789941230917302631 : Nat.Prime 1367423795137569629093068960789941230917302631 :=
  pock_of 1367423795137569629093068960789941230917302631 21390 2 150 [(2908583487240515402687, 1), (21979146016022698891, 1)]
    ⟨extraTen2908583487240515402687, extraTen21979146016022698891, trivial⟩ (by decide +kernel)
private theorem extraTen3457985087701649672129542329150878771058091627 : Nat.Prime 3457985087701649672129542329150878771058091627 :=
  pock_of 3457985087701649672129542329150878771058091627 12941178354 2 152 [(267207899706661416446895399085763869, 1)]
    ⟨extraTen267207899706661416446895399085763869, trivial⟩ (by decide +kernel)
private theorem extraTen16117262647720147230559301724280655323119824719 : Nat.Prime 16117262647720147230559301724280655323119824719 :=
  pock_of 16117262647720147230559301724280655323119824719 2751925641462 2 154 [(73211406582817365505717, 1), (79997393617, 1)]
    ⟨extraTen73211406582817365505717, extraTen79997393617, trivial⟩ (by decide +kernel)
private theorem extraTen24152889081506743833510622211640576041255064793 : Nat.Prime 24152889081506743833510622211640576041255064793 :=
  pock_of 24152889081506743833510622211640576041255064793 99818713719420045286248 2 155 [(241967544777204669149479, 1)]
    ⟨extraTen241967544777204669149479, trivial⟩ (by decide +kernel)
private theorem extraTen471214815736886390624737501951620653177687328331 : Nat.Prime 471214815736886390624737501951620653177687328331 :=
  pock_of 471214815736886390624737501951620653177687328331 12296670 2 159 [(38320522201285908349556221477165822387499, 1)]
    ⟨extraTen38320522201285908349556221477165822387499, trivial⟩ (by decide +kernel)
private theorem extraTen878033459966128854368536161395077220112481330103 : Nat.Prime 878033459966128854368536161395077220112481330103 :=
  pock_of 878033459966128854368536161395077220112481330103 243639859979187565159694 2 160 [(3603816961810489712408333, 1)]
    ⟨extraTen3603816961810489712408333, trivial⟩ (by decide +kernel)
private theorem extraTen5845296257595668545524969937697507923682374822769 : Nat.Prime 5845296257595668545524969937697507923682374822769 :=
  pock_of 5845296257595668545524969937697507923682374822769 10563903057320144 3 162 [(169571626806830167, 1), (3263089108439141, 1)]
    ⟨extraTen169571626806830167, extraTen3263089108439141, trivial⟩ (by decide +kernel)
private theorem extraTen7455602825647884208337395736200454918783366342657 : Nat.Prime 7455602825647884208337395736200454918783366342657 :=
  pock_of 7455602825647884208337395736200454918783366342657 150860761974784 3 163 [(43226490359557706629, 1), (1143290228161321, 1)]
    ⟨extraTen43226490359557706629, extraTen1143290228161321, trivial⟩ (by decide +kernel)
private theorem extraTen28823703291241135239378075616078003806433692452377 : Nat.Prime 28823703291241135239378075616078003806433692452377 :=
  pock_of 28823703291241135239378075616078003806433692452377 5885138966070216 3 165 [(180994500674494909151, 1), (27059992801861, 1)]
    ⟨extraTen180994500674494909151, extraTen27059992801861, trivial⟩ (by decide +kernel)
private theorem extraTen66189877376416536910469571972801055096366238040551 : Nat.Prime 66189877376416536910469571972801055096366238040551 :=
  pock_of 66189877376416536910469571972801055096366238040551 140509394321650 2 166 [(9069145208822883441487, 1), (51942142483141, 1)]
    ⟨extraTen9069145208822883441487, extraTen51942142483141, trivial⟩ (by decide +kernel)
private theorem extraTen463840287723948480420768289862982274834648178479273 : Nat.Prime 463840287723948480420768289862982274834648178479273 :=
  pock_of 463840287723948480420768289862982274834648178479273 134136 2 169 [(3457985087701649672129542329150878771058091627, 1)]
    ⟨extraTen3457985087701649672129542329150878771058091627, trivial⟩ (by decide +kernel)
private theorem extraTen25041779932584839840513928696231248692914949786038289 : Nat.Prime 25041779932584839840513928696231248692914949786038289 :=
  pock_of 25041779932584839840513928696231248692914949786038289 1386102979764432 2 175 [(29449325538410600473831, 1), (613471433780339, 1)]
    ⟨extraTen29449325538410600473831, extraTen613471433780339, trivial⟩ (by decide +kernel)
private theorem extraTen37655062972389867990357372885125574412752388332039169 : Nat.Prime 37655062972389867990357372885125574412752388332039169 :=
  pock_of 37655062972389867990357372885125574412752388332039169 933241506702637778598912 3 175 [(40348680059713676155121565589, 1)]
    ⟨extraTen40348680059713676155121565589, trivial⟩ (by decide +kernel)
private theorem extraTen302231429220543108236732017630881391885393600268795969 : Nat.Prime 302231429220543108236732017630881391885393600268795969 :=
  pock_of 302231429220543108236732017630881391885393600268795969 12595790320832 2 178 [(161570233917996756046751, 1), (148509025641134149, 1)]
    ⟨extraTen161570233917996756046751, extraTen148509025641134149, trivial⟩ (by decide +kernel)
private theorem extraTen59172164645028610815834244303800378546656478925516031549 : Nat.Prime 59172164645028610815834244303800378546656478925516031549 :=
  pock_of 59172164645028610815834244303800378546656478925516031549 3236149294945604 2 186 [(243039394706896008911, 1), (75233667462026213617, 1)]
    ⟨extraTen243039394706896008911, extraTen75233667462026213617, trivial⟩ (by decide +kernel)
private theorem extraTen264476244523458034906978299417485309897059948654792106081 : Nat.Prime 264476244523458034906978299417485309897059948654792106081 :=
  pock_of 264476244523458034906978299417485309897059948654792106081 363790793440 3 188 [(727000928260374160905203746096992788969189557, 1)]
    ⟨extraTen727000928260374160905203746096992788969189557, trivial⟩ (by decide +kernel)
private theorem extraTen311532723090035002320027134588551176448471666435989092897 : Nat.Prime 311532723090035002320027134588551176448471666435989092897 :=
  pock_of 311532723090035002320027134588551176448471666435989092897 821253089278984559456 3 188 [(734514437363434709147, 1), (516447665308153, 1)]
    ⟨extraTen734514437363434709147, extraTen516447665308153, trivial⟩ (by decide +kernel)
private theorem extraTen23333424573085279503956621667218539674189631721786244075977 : Nat.Prime 23333424573085279503956621667218539674189631721786244075977 :=
  pock_of 23333424573085279503956621667218539674189631721786244075977 39908368751263635016 2 194 [(584674976782819862320603205861926552561, 1)]
    ⟨extraTen584674976782819862320603205861926552561, trivial⟩ (by decide +kernel)
private theorem extraTen803713160161088567809274070890443146857481924154539338368093 : Nat.Prime 803713160161088567809274070890443146857481924154539338368093 :=
  pock_of 803713160161088567809274070890443146857481924154539338368093 33276067200444 2 200 [(24152889081506743833510622211640576041255064793, 1)]
    ⟨extraTen24152889081506743833510622211640576041255064793, trivial⟩ (by decide +kernel)
private theorem extraTen847676809695323228372386223737948820266344360100553839813537 : Nat.Prime 847676809695323228372386223737948820266344360100553839813537 :=
  pock_of 847676809695323228372386223737948820266344360100553839813537 800567062009915976736 3 200 [(1058845473316292572241703041514628906301, 1)]
    ⟨extraTen1058845473316292572241703041514628906301, trivial⟩ (by decide +kernel)
private theorem extraTen1716319040365034397790860195913303021663915471096474850983729 : Nat.Prime 1716319040365034397790860195913303021663915471096474850983729 :=
  pock_of 1716319040365034397790860195913303021663915471096474850983729 6067558356107094581036688 3 201 [(2132616588238256089, 1), (132639011168033779, 1)]
    ⟨extraTen2132616588238256089, extraTen132639011168033779, trivial⟩ (by decide +kernel)
private theorem extraTen2269474963255693085711432948387582114817557263546457947501201 : Nat.Prime 2269474963255693085711432948387582114817557263546457947501201 :=
  pock_of 2269474963255693085711432948387582114817557263546457947501201 140810199154800 3 201 [(16117262647720147230559301724280655323119824719, 1)]
    ⟨extraTen16117262647720147230559301724280655323119824719, trivial⟩ (by decide +kernel)
private theorem extraTen93461639715357977769163558199606896584051237541638188580280321 : Nat.Prime 93461639715357977769163558199606896584051237541638188580280321 :=
  pock_of 93461639715357977769163558199606896584051237541638188580280321 88390496041457326080 3 206 [(1057372046781162536274034354686893329625329, 1)]
    ⟨extraTen1057372046781162536274034354686893329625329, trivial⟩ (by decide +kernel)
private theorem extraTen3099117945581157517472560817353548774282450299539903688747366609 : Nat.Prime 3099117945581157517472560817353548774282450299539903688747366609 :=
  pock_of 3099117945581157517472560817353548774282450299539903688747366609 3856 3 211 [(803713160161088567809274070890443146857481924154539338368093, 1)]
    ⟨extraTen803713160161088567809274070890443146857481924154539338368093, trivial⟩ (by decide +kernel)
private theorem extraTen172554130923995153583835682645479679487525203688933692628724401167 : Nat.Prime 172554130923995153583835682645479679487525203688933692628724401167 :=
  pock_of 172554130923995153583835682645479679487525203688933692628724401167 5666585275800960631802 2 217 [(30451166359550632216927539305088965009260883, 1)]
    ⟨extraTen30451166359550632216927539305088965009260883, trivial⟩ (by decide +kernel)
private theorem extraTen471211668918301561515489208246219513333426679953187468148445645729 : Nat.Prime 471211668918301561515489208246219513333426679953187468148445645729 :=
  pock_of 471211668918301561515489208246219513333426679953187468148445645729 1015892067570336 3 219 [(463840287723948480420768289862982274834648178479273, 1)]
    ⟨extraTen463840287723948480420768289862982274834648178479273, trivial⟩ (by decide +kernel)
private theorem extraTen16975143302271505426897585653131126520182328037821729720833840187223 : Nat.Prime 16975143302271505426897585653131126520182328037821729720833840187223 :=
  pock_of 16975143302271505426897585653131126520182328037821729720833840187223 3946415875728088536770628762 2 224 [(3088888502468305782559, 1), (1392542208042011209, 1)]
    ⟨extraTen3088888502468305782559, extraTen1392542208042011209, trivial⟩ (by decide +kernel)
private theorem extraTen23877558370585153535255125267231814835993843079185883107034076803873 : Nat.Prime 23877558370585153535255125267231814835993843079185883107034076803873 :=
  pock_of 23877558370585153535255125267231814835993843079185883107034076803873 381911003680455648 3 224 [(1151524422482295553314574782122753, 1), (54294344049046663, 1)]
    ⟨extraTen1151524422482295553314574782122753, extraTen54294344049046663, trivial⟩ (by decide +kernel)
private theorem extraTen55861799521232816655091707637182753944289863494318023262600720752701 : Nat.Prime 55861799521232816655091707637182753944289863494318023262600720752701 :=
  pock_of 55861799521232816655091707637182753944289863494318023262600720752701 318121123957100 2 226 [(72348929868891011654068445743, 1), (2427114707434268120926259, 1)]
    ⟨extraTen72348929868891011654068445743, extraTen2427114707434268120926259, trivial⟩ (by decide +kernel)
private theorem extraTen111723599042465633310183415274365507888579726988636046525201441505403 : Nat.Prime 111723599042465633310183415274365507888579726988636046525201441505403 :=
  pock_of 111723599042465633310183415274365507888579726988636046525201441505403 2 2 227 [(55861799521232816655091707637182753944289863494318023262600720752701, 1)]
    ⟨extraTen55861799521232816655091707637182753944289863494318023262600720752701, trivial⟩ (by decide +kernel)
private theorem extraTen197107422273014301919781414466039325387889623676342705850752210599969 : Nat.Prime 197107422273014301919781414466039325387889623676342705850752210599969 :=
  pock_of 197107422273014301919781414466039325387889623676342705850752210599969 72082017941074175012556897048096 3 227 [(2734488127595793319170560907856266833, 1)]
    ⟨extraTen2734488127595793319170560907856266833, trivial⟩ (by decide +kernel)
private theorem extraTen244632073302845811971626698950940506248620356737789759359661904475149 : Nat.Prime 244632073302845811971626698950940506248620356737789759359661904475149 :=
  pock_of 244632073302845811971626698950940506248620356737789759359661904475149 9768957077389132 2 228 [(25041779932584839840513928696231248692914949786038289, 1)]
    ⟨extraTen25041779932584839840513928696231248692914949786038289, trivial⟩ (by decide +kernel)
private theorem extraTen14490869422104594749802050556758977478375639723179855016042772856263119 : Nat.Prime 14490869422104594749802050556758977478375639723179855016042772856263119 :=
  pock_of 14490869422104594749802050556758977478375639723179855016042772856263119 105915774658 2 234 [(7412717660801363096437645601377, 1), (18456797070699804965979155623, 1)]
    ⟨extraTen7412717660801363096437645601377, extraTen18456797070699804965979155623, trivial⟩ (by decide +kernel)
private theorem extraTen46969358074146395898552326198580577199735108493655633797055085659228609 : Nat.Prime 46969358074146395898552326198580577199735108493655633797055085659228609 :=
  pock_of 46969358074146395898552326198580577199735108493655633797055085659228609 192 2 235 [(244632073302845811971626698950940506248620356737789759359661904475149, 1)]
    ⟨extraTen244632073302845811971626698950940506248620356737789759359661904475149, trivial⟩ (by decide +kernel)
private theorem extraTen883423532389192164791648750371459256584513952652893606156996040365965313 : Nat.Prime 883423532389192164791648750371459256584513952652893606156996040365965313 :=
  pock_of 883423532389192164791648750371459256584513952652893606156996040365965313 664613997892457936451903530140172287 3 239 [(2, 120)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen15578566211941397840517234387216637465324132360973879251752384554033387041 : Nat.Prime 15578566211941397840517234387216637465324132360973879251752384554033387041 :=
  pock_of 15578566211941397840517234387216637465324132360973879251752384554033387041 910495086939905662568525280 3 244 [(4151648485371121641522947831249, 1), (4121253249196207, 1)]
    ⟨extraTen4151648485371121641522947831249, extraTen4121253249196207, trivial⟩ (by decide +kernel)
private theorem extraTen31474859175390153735107856059776876864094488913562623409377402922304455233 : Nat.Prime 31474859175390153735107856059776876864094488913562623409377402922304455233 :=
  pock_of 31474859175390153735107856059776876864094488913562623409377402922304455233 853480803998642890584304140591863104 3 245 [(28424558536929345188527, 1), (1297407217662379, 1)]
    ⟨extraTen28424558536929345188527, extraTen1297407217662379, trivial⟩ (by decide +kernel)
private theorem extraTen2695155945030251018331662354179230226777032634005050325012294828756577662449 : Nat.Prime 2695155945030251018331662354179230226777032634005050325012294828756577662449 :=
  pock_of 2695155945030251018331662354179230226777032634005050325012294828756577662449 19634081019449432256269606092014224 3 251 [(137269268796458651362764395780997274669127, 1)]
    ⟨extraTen137269268796458651362764395780997274669127, trivial⟩ (by decide +kernel)
private theorem extraTen6152896135288560374679945371974689688835168151742564408104565373600581564260451457 : Nat.Prime 6152896135288560374679945371974689688835168151742564408104565373600581564260451457 :=
  pock_of 6152896135288560374679945371974689688835168151742564408104565373600581564260451457 20358227306660068256101917824 3 272 [(302231429220543108236732017630881391885393600268795969, 1)]
    ⟨extraTen302231429220543108236732017630881391885393600268795969, trivial⟩ (by decide +kernel)
private theorem extraTen3108270227561166513471139050917630250627849827446163307471742778796333223910258298061 : Nat.Prime 3108270227561166513471139050917630250627849827446163307471742778796333223910258298061 :=
  pock_of 3108270227561166513471139050917630250627849827446163307471742778796333223910258298061 13582741131511906023614836716184501020 3 281 [(165768537521, 1), (111349165273, 1), (35273039401, 1), (47392381, 1), (7416361, 1)]
    ⟨extraTen165768537521, extraTen111349165273, extraTen35273039401, extraTen47392381, extraTen7416361, trivial⟩ (by decide +kernel)
private theorem extraTen8877945148742945001146041439025147034098690503591013177336356694416517527310181938001 : Nat.Prime 8877945148742945001146041439025147034098690503591013177336356694416517527310181938001 :=
  pock_of 8877945148742945001146041439025147034098690503591013177336356694416517527310181938001 150035835295216490444379162000 3 283 [(59172164645028610815834244303800378546656478925516031549, 1)]
    ⟨extraTen59172164645028610815834244303800378546656478925516031549, trivial⟩ (by decide +kernel)
private theorem extraTen15541351137805832567355695254588151253139260287603415802670284661840802443732044480513 : Nat.Prime 15541351137805832567355695254588151253139260287603415802670284661840802443732044480513 :=
  pock_of 15541351137805832567355695254588151253139260287603415802670284661840802443732044480513 2787593149816327892691964784081045188247553 5 284 [(2, 142)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen9677128542624441245658798058850378172919934417075002277675884548662430238185840815294881 : Nat.Prime 9677128542624441245658798058850378172919934417075002277675884548662430238185840815294881 :=
  pock_of 9677128542624441245658798058850378172919934417075002277675884548662430238185840815294881 206030674878460320 3 293 [(46969358074146395898552326198580577199735108493655633797055085659228609, 1)]
    ⟨extraTen46969358074146395898552326198580577199735108493655633797055085659228609, trivial⟩ (by decide +kernel)
private theorem extraTen104886494183129851957959054994849269139356146486418902031464301073049647115734373452603313483 : Nat.Prime 104886494183129851957959054994849269139356146486418902031464301073049647115734373452603313483 :=
  pock_of 104886494183129851957959054994849269139356146486418902031464301073049647115734373452603313483 119456147134957668371932862289703331904274694 2 306 [(878033459966128854368536161395077220112481330103, 1)]
    ⟨extraTen878033459966128854368536161395077220112481330103, trivial⟩ (by decide +kernel)
private theorem extraTen588943501843708599443948572545716455743917429442946085514657968934735722314417529833656361841 : Nat.Prime 588943501843708599443948572545716455743917429442946085514657968934735722314417529833656361841 :=
  pock_of 588943501843708599443948572545716455743917429442946085514657968934735722314417529833656361841 5271433313026855188883280 3 309 [(111723599042465633310183415274365507888579726988636046525201441505403, 1)]
    ⟨extraTen111723599042465633310183415274365507888579726988636046525201441505403, trivial⟩ (by decide +kernel)
private theorem extraTen285624632173230429471446310880260222307530705787496280822671511611429828488343309555877721891789 : Nat.Prime 285624632173230429471446310880260222307530705787496280822671511611429828488343309555877721891789 :=
  pock_of 285624632173230429471446310880260222307530705787496280822671511611429828488343309555877721891789 4315231323800556369048090408539725517900258388 2 318 [(66189877376416536910469571972801055096366238040551, 1)]
    ⟨extraTen66189877376416536910469571972801055096366238040551, trivial⟩ (by decide +kernel)
private theorem extraTen3002073757428777382273857922385512797763792723266417656025021527116989779952950182556537541850817 : Nat.Prime 3002073757428777382273857922385512797763792723266417656025021527116989779952950182556537541850817 :=
  pock_of 3002073757428777382273857922385512797763792723266417656025021527116989779952950182556537541850817 439539775647383422683167146950422248434648096832 3 321 [(6496931962870097115963241, 1), (1051271418580174672049443, 1)]
    ⟨extraTen6496931962870097115963241, extraTen1051271418580174672049443, trivial⟩ (by decide +kernel)
private theorem extraTen33770734168253651800370989375796994825389296318018601048482005531172856260013942500368975908606689 : Nat.Prime 33770734168253651800370989375796994825389296318018601048482005531172856260013942500368975908606689 :=
  pock_of 33770734168253651800370989375796994825389296318018601048482005531172856260013942500368975908606689 51406167688539676990752 3 324 [(163603443575307332430047071855052284747907, 1), (4015437153292634231779389251064917, 1)]
    ⟨extraTen163603443575307332430047071855052284747907, extraTen4015437153292634231779389251064917, trivial⟩ (by decide +kernel)
private theorem extraTen655065662598900362767578455116791254630312910908827632908253411351301525671199788835777321465298977 : Nat.Prime 655065662598900362767578455116791254630312910908827632908253411351301525671199788835777321465298977 :=
  pock_of 655065662598900362767578455116791254630312910908827632908253411351301525671199788835777321465298977 6245472 3 329 [(104886494183129851957959054994849269139356146486418902031464301073049647115734373452603313483, 1)]
    ⟨extraTen104886494183129851957959054994849269139356146486418902031464301073049647115734373452603313483, trivial⟩ (by decide +kernel)
private theorem extraTen741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 : Nat.Prime 741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 :=
  pock_of 741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737 43689767409992306677793779935232 3 329 [(16975143302271505426897585653131126520182328037821729720833840187223, 1)]
    ⟨extraTen16975143302271505426897585653131126520182328037821729720833840187223, trivial⟩ (by decide +kernel)
private theorem extraTen7857910537107244650997379051129365156632153489653285061191534178529543993418529855775986967586885057 : Nat.Prime 7857910537107244650997379051129365156632153489653285061191534178529543993418529855775986967586885057 :=
  pock_of 7857910537107244650997379051129365156632153489653285061191534178529543993418529855775986967586885057 336766277598669116279592869408512771080128 3 332 [(23333424573085279503956621667218539674189631721786244075977, 1)]
    ⟨extraTen23333424573085279503956621667218539674189631721786244075977, trivial⟩ (by decide +kernel)
private theorem extraTen364952804762350789652056388335706085906866537730605804378200398905343501574125893607188953728622142057 : Nat.Prime 364952804762350789652056388335706085906866537730605804378200398905343501574125893607188953728622142057 :=
  pock_of 364952804762350789652056388335706085906866537730605804378200398905343501574125893607188953728622142057 10207068420033170817058564101234597785276536 2 338 [(248411481702484405280107514962673, 1), (143934205356066201563895827, 1)]
    ⟨extraTen248411481702484405280107514962673, extraTen143934205356066201563895827, trivial⟩ (by decide +kernel)
private theorem extraTen18347988927920572092886567162416695526372519913346248798338768106859275713914500070771500472538615219486721 : Nat.Prime 18347988927920572092886567162416695526372519913346248798338768106859275713914500070771500472538615219486721 :=
  pock_of 18347988927920572092886567162416695526372519913346248798338768106859275713914500070771500472538615219486721 95780971304118053647396689196894323976171195136475135 11 353 [(2, 177)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen61138085212831760012082560001130966245067663049594184076112874904437731971413080237731822785297556226950049 : Nat.Prime 61138085212831760012082560001130966245067663049594184076112874904437731971413080237731822785297556226950049 :=
  pock_of 61138085212831760012082560001130966245067663049594184076112874904437731971413080237731822785297556226950049 354312498260393586437471389232692628546144 3 355 [(172554130923995153583835682645479679487525203688933692628724401167, 1)]
    ⟨extraTen172554130923995153583835682645479679487525203688933692628724401167, trivial⟩ (by decide +kernel)
private theorem extraTen1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 : Nat.Prime 1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 :=
  pock_of 1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001 27154876702967662113688000 3 360 [(1367423795137569629093068960789941230917302631, 1), (39154076560113610487929349028530941903, 1)]
    ⟨extraTen1367423795137569629093068960789941230917302631, extraTen39154076560113610487929349028530941903, trivial⟩ (by decide +kernel)
private theorem extraTen300613450595050653169853516389035139504087366260264943426013315702268533480936328328948524855350568033150042113 : Nat.Prime 300613450595050653169853516389035139504087366260264943426013315702268533480936328328948524855350568033150042113 :=
  pock_of 300613450595050653169853516389035139504087366260264943426013315702268533480936328328948524855350568033150042113 12259964326927110866866776217202473468949912977468817407 3 367 [(2, 184)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen514032034228747931945571962470228019101894473686825197910636442532520433593399910044880487939432413264840902977 : Nat.Prime 514032034228747931945571962470228019101894473686825197910636442532520433593399910044880487939432413264840902977 :=
  pock_of 514032034228747931945571962470228019101894473686825197910636442532520433593399910044880487939432413264840902977 1799676835704384 3 368 [(285624632173230429471446310880260222307530705787496280822671511611429828488343309555877721891789, 1)]
    ⟨extraTen285624632173230429471446310880260222307530705787496280822671511611429828488343309555877721891789, trivial⟩ (by decide +kernel)
private theorem extraTen93494255860086990512492657107875993907936741226417407522152230021039368123083029492734398464387952766267944617520881 : Nat.Prime 93494255860086990512492657107875993907936741226417407522152230021039368123083029492734398464387952766267944617520881 :=
  pock_of 93494255860086990512492657107875993907936741226417407522152230021039368123083029492734398464387952766267944617520881 266786745934087260641675140394154652455059506308493360 3 386 [(1316290420908171460047295585884961457, 1), (266237335768145697199958069, 1)]
    ⟨extraTen1316290420908171460047295585884961457, extraTen266237335768145697199958069, trivial⟩ (by decide +kernel)
private theorem extraTen1872291970855130338581402920066957633405194531207487931491005489894425834163480404545369495166430812046758483848544641 : Nat.Prime 1872291970855130338581402920066957633405194531207487931491005489894425834163480404545369495166430812046758483848544641 :=
  pock_of 1872291970855130338581402920066957633405194531207487931491005489894425834163480404545369495166430812046758483848544641 129204943907582757859468435496804903100805842560 3 390 [(14490869422104594749802050556758977478375639723179855016042772856263119, 1)]
    ⟨extraTen14490869422104594749802050556758977478375639723179855016042772856263119, trivial⟩ (by decide +kernel)
private theorem extraTen99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 : Nat.Prime 99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 :=
  pock_of 99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273 272186443026102406496 3 406 [(364952804762350789652056388335706085906866537730605804378200398905343501574125893607188953728622142057, 1)]
    ⟨extraTen364952804762350789652056388335706085906866537730605804378200398905343501574125893607188953728622142057, trivial⟩ (by decide +kernel)
private theorem extraTen93946591029771824533206167634774407297228901800474680692600398205491737978152291520376960470230165276165539749093064229262216604321 : Nat.Prime 93946591029771824533206167634774407297228901800474680692600398205491737978152291520376960470230165276165539749093064229262216604321 :=
  pock_of 93946591029771824533206167634774407297228901800474680692600398205491737978152291520376960470230165276165539749093064229262216604321 38224807272819041988280395917305299516860816562893631365383503235 3 436 [(471214815736886390624737501951620653177687328331, 1), (804113, 1), (63197, 1), (829, 1), (73, 1), (53, 1), (2, 5)]
    ⟨extraTen471214815736886390624737501951620653177687328331, extraTen804113, extraTen63197, extraTen829, extraTen73, extraTen53, extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen372141426839350727961253789638658321589064376671906846864122981980486452795766387922536388620964160938928854673786761803650320718322728961 : Nat.Prime 372141426839350727961253789638658321589064376671906846864122981980486452795766387922536388620964160938928854673786761803650320718322728961 :=
  pock_of 372141426839350727961253789638658321589064376671906846864122981980486452795766387922536388620964160938928854673786761803650320718322728961 431359146674410236714672241392314090778194310760649159697657763987455 11 457 [(2, 229)]
    ⟨extraTen2, trivial⟩ (by decide +kernel)
private theorem extraTen15255571944415415288648558322393974819898699383244253308807563712097988277253338773528334738776116890765433406659194077876452761306660938631937039831301337084783756630152608542961 : Nat.Prime 15255571944415415288648558322393974819898699383244253308807563712097988277253338773528334738776116890765433406659194077876452761306660938631937039831301337084783756630152608542961 :=
  pock_of 15255571944415415288648558322393974819898699383244253308807563712097988277253338773528334738776116890765433406659194077876452761306660938631937039831301337084783756630152608542961 118129529300354326444947860049519243569220432817309680 3 592 [(6152896135288560374679945371974689688835168151742564408104565373600581564260451457, 1), (20988936657440586486151264256610222593863921, 1)]
    ⟨extraTen6152896135288560374679945371974689688835168151742564408104565373600581564260451457, extraTen20988936657440586486151264256610222593863921, trivial⟩ (by decide +kernel)
private theorem extraTen1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 : Nat.Prime 1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 :=
  pock_of 1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641 25110080491246054072026692604132240847018006598430139872844470905424045237910027853040 3 688 [(33770734168253651800370989375796994825389296318018601048482005531172856260013942500368975908606689, 1), (1425343275103126327372769, 1)]
    ⟨extraTen33770734168253651800370989375796994825389296318018601048482005531172856260013942500368975908606689, extraTen1425343275103126327372769, trivial⟩ (by decide +kernel)
private theorem extraTen10084786891164868903044000461741193511166162933699139834764709537603304010587634094053631800618313958847949862753441381884114308571221779233867837717363364521350181435128687986278658451823408133532192171438161388219841827075198840055685217831601941566655243743704980863680404547437764128787958275830001 : Nat.Prime 10084786891164868903044000461741193511166162933699139834764709537603304010587634094053631800618313958847949862753441381884114308571221779233867837717363364521350181435128687986278658451823408133532192171438161388219841827075198840055685217831601941566655243743704980863680404547437764128787958275830001 :=
  pock_of 10084786891164868903044000461741193511166162933699139834764709537603304010587634094053631800618313958847949862753441381884114308571221779233867837717363364521350181435128687986278658451823408133532192171438161388219841827075198840055685217831601941566655243743704980863680404547437764128787958275830001 9658466571308120324893472563350314124692950471168850217783217994618759824232073442420636057016105586468735175296492682007092252023330000 3 1000 [(8877945148742945001146041439025147034098690503591013177336356694416517527310181938001, 1), (5519485418336288303251, 1), (94291866932171243501, 1), (47970133603445383501, 1), (4710883168879506001, 1)]
    ⟨extraTen8877945148742945001146041439025147034098690503591013177336356694416517527310181938001, extraTen5519485418336288303251, extraTen94291866932171243501, extraTen47970133603445383501, extraTen4710883168879506001, trivial⟩ (by decide +kernel)

private def extraTenRows : List (ℕ × List {p : ℕ // p.Prime}) := [
  (116, [⟨82280195167144119832390568177, extraTen82280195167144119832390568177⟩]),
  (248, [⟨197107422273014301919781414466039325387889623676342705850752210599969, extraTen197107422273014301919781414466039325387889623676342705850752210599969⟩]),
  (256, [⟨93461639715357977769163558199606896584051237541638188580280321, extraTen93461639715357977769163558199606896584051237541638188580280321⟩]),
  (272, [⟨335631827046798245410603730138717057, extraTen335631827046798245410603730138717057⟩, ⟨63406006407727721042109834220642811713, extraTen63406006407727721042109834220642811713⟩]),
  (274, [⟨168434085820849, extraTen168434085820849⟩, ⟨206875670104957744917147613, extraTen206875670104957744917147613⟩, ⟨921525707911840587390617330886362701, extraTen921525707911840587390617330886362701⟩]),
  (276, [⟨5770338946481798744593, extraTen5770338946481798744593⟩, ⟨17631969887860014158574508770817, extraTen17631969887860014158574508770817⟩]),
  (292, [⟨23877558370585153535255125267231814835993843079185883107034076803873, extraTen23877558370585153535255125267231814835993843079185883107034076803873⟩]),
  (296, [⟨6152896135288560374679945371974689688835168151742564408104565373600581564260451457, extraTen6152896135288560374679945371974689688835168151742564408104565373600581564260451457⟩]),
  (302, [⟨4373689270176379261201, extraTen4373689270176379261201⟩, ⟨130530323901899210670077, extraTen130530323901899210670077⟩]),
  (328, [⟨18093927039368350337, extraTen18093927039368350337⟩, ⟨25394524415842506913, extraTen25394524415842506913⟩, ⟨378321539354637595471013489406983903120592833, extraTen378321539354637595471013489406983903120592833⟩]),
  (344, [⟨33770734168253651800370989375796994825389296318018601048482005531172856260013942500368975908606689, extraTen33770734168253651800370989375796994825389296318018601048482005531172856260013942500368975908606689⟩]),
  (388, [⟨1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001, extraTen1453877963178138896046426642058339479766721357185952218845250161520480654019427312503941108372323925802584001⟩]),
  (404, [⟨588943501843708599443948572545716455743917429442946085514657968934735722314417529833656361841, extraTen588943501843708599443948572545716455743917429442946085514657968934735722314417529833656361841⟩]),
  (424, [⟨99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273, extraTen99335205800663868215396640964567095667094665346141013294320587365443384719802857319737050495099341955640963272958071602273⟩]),
  (436, [⟨35695338233523972669330604417, extraTen35695338233523972669330604417⟩, ⟨576694829762330794568961139476826913, extraTen576694829762330794568961139476826913⟩, ⟨847676809695323228372386223737948820266344360100553839813537, extraTen847676809695323228372386223737948820266344360100553839813537⟩]),
  (472, [⟨1872291970855130338581402920066957633405194531207487931491005489894425834163480404545369495166430812046758483848544641, extraTen1872291970855130338581402920066957633405194531207487931491005489894425834163480404545369495166430812046758483848544641⟩]),
  (478, [⟨2269474963255693085711432948387582114817557263546457947501201, extraTen2269474963255693085711432948387582114817557263546457947501201⟩, ⟨883423532389192164791648750371459256584513952652893606156996040365965313, extraTen883423532389192164791648750371459256584513952652893606156996040365965313⟩]),
  (488, [⟨3002073757428777382273857922385512797763792723266417656025021527116989779952950182556537541850817, extraTen3002073757428777382273857922385512797763792723266417656025021527116989779952950182556537541850817⟩]),
  (512, [⟨7455602825647884208337395736200454918783366342657, extraTen7455602825647884208337395736200454918783366342657⟩, ⟨741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737, extraTen741640062627530801524787141901937474059940781097519023905821316144415759504705008092818711693940737⟩]),
  (536, [⟨311532723090035002320027134588551176448471666435989092897, extraTen311532723090035002320027134588551176448471666435989092897⟩, ⟨655065662598900362767578455116791254630312910908827632908253411351301525671199788835777321465298977, extraTen655065662598900362767578455116791254630312910908827632908253411351301525671199788835777321465298977⟩]),
  (548, [⟨15164972751718165538717288739219937057169, extraTen15164972751718165538717288739219937057169⟩, ⟨93494255860086990512492657107875993907936741226417407522152230021039368123083029492734398464387952766267944617520881, extraTen93494255860086990512492657107875993907936741226417407522152230021039368123083029492734398464387952766267944617520881⟩]),
  (556, [⟨77764617112817456421627629713, extraTen77764617112817456421627629713⟩, ⟨1716319040365034397790860195913303021663915471096474850983729, extraTen1716319040365034397790860195913303021663915471096474850983729⟩, ⟨15578566211941397840517234387216637465324132360973879251752384554033387041, extraTen15578566211941397840517234387216637465324132360973879251752384554033387041⟩]),
  (566, [⟨3108270227561166513471139050917630250627849827446163307471742778796333223910258298061, extraTen3108270227561166513471139050917630250627849827446163307471742778796333223910258298061⟩, ⟨15541351137805832567355695254588151253139260287603415802670284661840802443732044480513, extraTen15541351137805832567355695254588151253139260287603415802670284661840802443732044480513⟩]),
  (584, [⟨32871186029052837857, extraTen32871186029052837857⟩, ⟨79778881726281213651073, extraTen79778881726281213651073⟩, ⟨93946591029771824533206167634774407297228901800474680692600398205491737978152291520376960470230165276165539749093064229262216604321, extraTen93946591029771824533206167634774407297228901800474680692600398205491737978152291520376960470230165276165539749093064229262216604321⟩]),
  (592, [⟨31474859175390153735107856059776876864094488913562623409377402922304455233, extraTen31474859175390153735107856059776876864094488913562623409377402922304455233⟩, ⟨7857910537107244650997379051129365156632153489653285061191534178529543993418529855775986967586885057, extraTen7857910537107244650997379051129365156632153489653285061191534178529543993418529855775986967586885057⟩]),
  (596, [⟨15255571944415415288648558322393974819898699383244253308807563712097988277253338773528334738776116890765433406659194077876452761306660938631937039831301337084783756630152608542961, extraTen15255571944415415288648558322393974819898699383244253308807563712097988277253338773528334738776116890765433406659194077876452761306660938631937039831301337084783756630152608542961⟩]),
  (632, [⟨471211668918301561515489208246219513333426679953187468148445645729, extraTen471211668918301561515489208246219513333426679953187468148445645729⟩, ⟨514032034228747931945571962470228019101894473686825197910636442532520433593399910044880487939432413264840902977, extraTen514032034228747931945571962470228019101894473686825197910636442532520433593399910044880487939432413264840902977⟩]),
  (664, [⟨3508428556083287152033, extraTen3508428556083287152033⟩]),
  (692, [⟨1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641, extraTen1208670933260196118391771572352970741165059697339883699333244692800719704571939527140088818078489993388553071887908597820087185719251793167079001555756406445302211321490910983040363914955037389078881721446641⟩]),
  (706, [⟨363408425861746508790313639089881017, extraTen363408425861746508790313639089881017⟩, ⟨18347988927920572092886567162416695526372519913346248798338768106859275713914500070771500472538615219486721, extraTen18347988927920572092886567162416695526372519913346248798338768106859275713914500070771500472538615219486721⟩]),
  (734, [⟨300613450595050653169853516389035139504087366260264943426013315702268533480936328328948524855350568033150042113, extraTen300613450595050653169853516389035139504087366260264943426013315702268533480936328328948524855350568033150042113⟩]),
  (764, [⟨264476244523458034906978299417485309897059948654792106081, extraTen264476244523458034906978299417485309897059948654792106081⟩, ⟨2695155945030251018331662354179230226777032634005050325012294828756577662449, extraTen2695155945030251018331662354179230226777032634005050325012294828756577662449⟩, ⟨9677128542624441245658798058850378172919934417075002277675884548662430238185840815294881, extraTen9677128542624441245658798058850378172919934417075002277675884548662430238185840815294881⟩]),
  (772, [⟨61138085212831760012082560001130966245067663049594184076112874904437731971413080237731822785297556226950049, extraTen61138085212831760012082560001130966245067663049594184076112874904437731971413080237731822785297556226950049⟩]),
  (796, [⟨8214796852906477415899530941807101361, extraTen8214796852906477415899530941807101361⟩]),
  (872, [⟨17547835073985096343806660481, extraTen17547835073985096343806660481⟩]),
  (914, [⟨6196333979234679466021864314534473, extraTen6196333979234679466021864314534473⟩, ⟨5845296257595668545524969937697507923682374822769, extraTen5845296257595668545524969937697507923682374822769⟩, ⟨28823703291241135239378075616078003806433692452377, extraTen28823703291241135239378075616078003806433692452377⟩, ⟨372141426839350727961253789638658321589064376671906846864122981980486452795766387922536388620964160938928854673786761803650320718322728961, extraTen372141426839350727961253789638658321589064376671906846864122981980486452795766387922536388620964160938928854673786761803650320718322728961⟩]),
  (928, [⟨189546985765489533095169829108497477761, extraTen189546985765489533095169829108497477761⟩, ⟨4971141705173876156149290559555016352907777, extraTen4971141705173876156149290559555016352907777⟩, ⟨37655062972389867990357372885125574412752388332039169, extraTen37655062972389867990357372885125574412752388332039169⟩]),
  (944, [⟨33803203708913089579238660220728641, extraTen33803203708913089579238660220728641⟩]),
  (956, [⟨8806289643641483412983387861556412577, extraTen8806289643641483412983387861556412577⟩]),
  (964, [⟨442593060923913234007268894869422114481, extraTen442593060923913234007268894869422114481⟩, ⟨23623969993379158557066131313305487489116369, extraTen23623969993379158557066131313305487489116369⟩, ⟨3099117945581157517472560817353548774282450299539903688747366609, extraTen3099117945581157517472560817353548774282450299539903688747366609⟩]),
  (1004, [⟨10084786891164868903044000461741193511166162933699139834764709537603304010587634094053631800618313958847949862753441381884114308571221779233867837717363364521350181435128687986278658451823408133532192171438161388219841827075198840055685217831601941566655243743704980863680404547437764128787958275830001, extraTen10084786891164868903044000461741193511166162933699139834764709537603304010587634094053631800618313958847949862753441381884114308571221779233867837717363364521350181435128687986278658451823408133532192171438161388219841827075198840055685217831601941566655243743704980863680404547437764128787958275830001⟩])]

def tenExtraHints (a : ℕ) : Finset {p : ℕ // p.Prime} :=
  (extraTenRows.flatMap fun (d,qs) =>
    if a % d = 0 ∧ a / d % 2 = 1 then qs else []).toFinset

#print axioms tenExtraHints
end Erdos1052Nine
