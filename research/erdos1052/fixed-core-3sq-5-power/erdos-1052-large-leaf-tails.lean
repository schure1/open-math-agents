import «erdos-1052-child-paths»
import «erdos-1052-geometric-tail»
import «erdos-1052-finite-certificate»
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.List.Nodup
import Mathlib.Data.Rat.BigOperators

namespace Erdos1052FixedCore

open Finset Erdos1052ChildPaths
open scoped BigOperators

/-- The residue of a free leaf forces the two exponents in its successor to have odd sum. -/
theorem odd_shape_of_mod_three {p t j : ℕ} (hp : p % 3 = 1)
    (hshape : p + 1 = 2 ^ t * 5 ^ j) : Odd (t + j) := by
  have hbase : (2 : ℕ) ≡ 5 [MOD 3] := by decide
  have hpow : (2 : ℕ) ^ (t + j) ≡ p + 1 [MOD 3] := by
    rw [pow_add, hshape]
    exact (Nat.ModEq.refl _).mul (hbase.pow j)
  by_contra hn
  obtain ⟨k, hk⟩ := Nat.not_odd_iff_even.mp hn
  have heven : (2 : ℕ) ^ (t + j) ≡ 1 [MOD 3] := by
    rw [hk, ← two_mul, pow_mul]
    simpa using (show (4 : ℕ) ≡ 1 [MOD 3] by decide).pow k
  have hz := heven.symm.trans hpow
  change (1 : ℕ) % 3 = (p + 1) % 3 at hz
  omega

private theorem basicCap_eq_shape {p : ℕ} {z : ℕ × ℕ} (hp : 1 < p)
    (hshape : p + 1 = 2 ^ z.1 * 5 ^ z.2) :
    (basicCap p : ℝ) = 1 + 2 / ((2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2 - 2) := by
  have hp' : (1 : ℝ) < p := by exact_mod_cast hp
  have hw : (p : ℝ) + 1 = (2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2 := by exact_mod_cast hshape
  have hbase : (p : ℝ) + 1 - 2 = (p : ℝ) - 1 := by ring
  have hden : (p : ℝ) - 1 ≠ 0 := ne_of_gt (sub_pos.mpr hp')
  unfold basicCap
  rw [← hw, hbase]
  field_simp [hden]
  ring

private theorem odd_index {t m : ℕ} (ht : Odd t) (hm : Odd m) (hle : m ≤ t) :
    m + 2 * ((t - m) / 2) = t := by
  obtain ⟨a, ha⟩ := ht
  obtain ⟨b, hb⟩ := hm
  omega

/-- The first omitted odd exponent suffices for the finite family of large Mersenne leaves. -/
theorem large_mersenne_caps_le (S : Finset ℕ) (t : ℕ → ℕ) {X m : ℕ}
    (hX : 0 < X) (hm : 3 ≤ m) (hodd : Odd m) (hprev : (2 : ℕ) ^ (m - 2) ≤ X + 1)
    (hlarge : ∀ p ∈ S, X < p) (hshape : ∀ p ∈ S, p + 1 = 2 ^ t p)
    (hthree : ∀ p ∈ S, p % 3 = 1) :
    (∏ p ∈ S, basicCap p : ℝ) ≤ 1 / (1 - 8 / (3 * ((2 : ℝ) ^ m - 2))) := by
  classical
  let index := fun p => (t p - m) / 2
  have htodd : ∀ p ∈ S, Odd (t p) := by
    intro p hp
    have hform : p + 1 = 2 ^ t p * 5 ^ (0 : ℕ) := by simpa using hshape p hp
    simpa using odd_shape_of_mod_three (hthree p hp) hform
  have htm : ∀ p ∈ S, m ≤ t p := by
    intro p hp
    by_contra hnot
    obtain ⟨a, ha⟩ := htodd p hp
    obtain ⟨b, hb⟩ := hodd
    have hle : t p ≤ m - 2 := by omega
    have hbound : (2 : ℕ) ^ t p ≤ 2 ^ (m - 2) := pow_le_pow_right₀ (by decide) hle
    have hlarge' := hlarge p hp
    have hshape' := hshape p hp
    omega
  have htindex : ∀ p ∈ S, m + 2 * index p = t p :=
    fun p hp => odd_index (htodd p hp) hodd (htm p hp)
  have hinj : ∀ p ∈ S, ∀ q ∈ S, index p = index q → p = q := by
    intro p hp q hq h
    have ht : t p = t q := by rw [← htindex p hp, ← htindex q hq, h]
    have hp' := hshape p hp
    have hq' := hshape q hq
    rw [ht] at hp'
    omega
  calc
    _ = ∏ p ∈ S, (1 + 2 / ((2 : ℝ) ^ (m + 2 * index p) - 2)) := by
      apply Finset.prod_congr rfl
      intro p hp
      have hform : p + 1 = 2 ^ t p * 5 ^ (0 : ℕ) := by simpa using hshape p hp
      rw [htindex p hp]
      have hlt := hlarge p hp
      simpa using basicCap_eq_shape (z := (t p, 0)) (by omega) hform
    _ = ∏ i ∈ S.image index, (1 + 2 / ((2 : ℝ) ^ (m + 2 * i) - 2)) := by
      rw [Finset.prod_image hinj]
    _ ≤ _ := mersenne_tail_prod_le _ _ hm

/-- Map the large non-Mersenne leaves injectively into their exponent pairs. -/
theorem large_non_mersenne_caps_le (S checked : Finset (ℕ × ℕ)) {X : ℕ}
    (hX : 0 < X) (hdis : Disjoint S checked)
    (hshape : ∀ z ∈ S ∪ checked, 1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2))
    (hlarge : ∀ z ∈ S, X + 2 ≤ 2 ^ z.1 * 5 ^ z.2)
    (hB : 2 * ((X : ℝ) + 2) / X * (7 / 72 - ∑ z ∈ checked, leafReciprocal z) < 1) :
    (∏ z ∈ S, basicCap (2 ^ z.1 * 5 ^ z.2 - 1) : ℝ) ≤
      1 / (1 - 2 * ((X : ℝ) + 2) / X * (7 / 72 - ∑ z ∈ checked, leafReciprocal z)) := by
  have hX' : (0 : ℝ) < X := by exact_mod_cast hX
  have hlarge' : ∀ z ∈ S, (X : ℝ) + 2 ≤ (2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2 := by
    intro z hz
    exact_mod_cast hlarge z hz
  calc
    _ = ∏ z ∈ S, (1 + 2 / ((2 : ℝ) ^ z.1 * (5 : ℝ) ^ z.2 - 2)) := by
      apply Finset.prod_congr rfl
      intro z hz
      have h := hlarge z hz
      exact basicCap_eq_shape (by omega) (by omega)
    _ ≤ _ := non_mersenne_tail_prod_le S checked (X : ℝ) hX' hdis hshape hlarge' hB

/-- Exact cutoff data identifying the first omitted odd Mersenne exponent. -/
structure TailCutoffCorrect (cfg : CapConfig) : Prop where
  cutoff_pos : 0 < cfg.cutoff
  first_ge : 3 ≤ cfg.firstOmittedMersenne
  first_odd : Odd cfg.firstOmittedMersenne
  previous_le : (2 : ℕ) ^ (cfg.firstOmittedMersenne - 2) ≤ cfg.cutoff + 1
  first_gt : cfg.cutoff + 1 < (2 : ℕ) ^ cfg.firstOmittedMersenne

theorem tailCutoffCorrect_1024 {cfg : CapConfig}
    (hX : cfg.cutoff = 1024) (hm : cfg.firstOmittedMersenne = 11) : TailCutoffCorrect cfg := by
  constructor <;> norm_num [hX, hm, Nat.odd_iff]

theorem tailCutoffCorrect_4096 {cfg : CapConfig}
    (hX : cfg.cutoff = 4096) (hm : cfg.firstOmittedMersenne = 13) : TailCutoffCorrect cfg := by
  constructor <;> norm_num [hX, hm, Nat.odd_iff]

theorem checkedShapeIndices_nodup (cfg : CapConfig) : (checkedShapeIndices cfg).Nodup := by
  let indices := (List.range (Nat.log2 (cfg.cutoff + 1) + 1)).map (· + 1)
  let rows := fun t : ℕ => (indices.filter fun j => decide
    ((t + j) % 2 = 1 ∧ 2^t * 5^j ≤ cfg.cutoff + 1)).map fun j => (t, j)
  have hindices : indices.Nodup := List.nodup_range.map (fun _ _ h => Nat.add_right_cancel h)
  change (indices.flatMap rows).Nodup
  refine List.nodup_flatMap.mpr ⟨?_, ?_⟩
  · intro t _
    exact (hindices.filter _).map (fun _ _ h => congrArg Prod.snd h)
  · refine hindices.imp ?_
    intro a b hab z hza hzb
    obtain ⟨j, _, hja⟩ := List.mem_map.mp hza
    obtain ⟨k, _, hkb⟩ := List.mem_map.mp hzb
    exact hab (congrArg Prod.fst (hja.trans hkb.symm))

theorem checkedShapeIndices_valid (cfg : CapConfig) {z : ℕ × ℕ}
    (hz : z ∈ checkedShapeIndices cfg) :
    1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2) ∧ 2^z.1 * 5^z.2 ≤ cfg.cutoff + 1 := by
  unfold checkedShapeIndices at hz
  obtain ⟨t, ht, hz⟩ := List.mem_flatMap.mp hz
  obtain ⟨j, hjf, rfl⟩ := List.mem_map.mp hz
  obtain ⟨hjbase, hfilter⟩ := List.mem_filter.mp hjf
  obtain ⟨a, _, rfl⟩ := List.mem_map.mp ht
  obtain ⟨b, _, rfl⟩ := List.mem_map.mp hjbase
  obtain ⟨hpar, hcut⟩ := of_decide_eq_true hfilter
  exact ⟨by omega, by omega, Nat.odd_iff.mpr hpar, hcut⟩

theorem mem_checkedShapeIndices_iff (cfg : CapConfig) {z : ℕ × ℕ} :
    z ∈ checkedShapeIndices cfg ↔
      1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2) ∧ 2^z.1 * 5^z.2 ≤ cfg.cutoff + 1 := by
  refine ⟨checkedShapeIndices_valid cfg, ?_⟩
  rcases z with ⟨t, j⟩
  rintro ⟨ht, hj, hodd, hcut⟩
  let indices := (List.range (Nat.log2 (cfg.cutoff + 1) + 1)).map (· + 1)
  have htprod : (2 : ℕ)^t ≤ 2^t * 5^j :=
    le_mul_of_one_le_right (Nat.zero_le _) (one_le_pow₀ (by decide))
  have hjprod : (2 : ℕ)^j ≤ 2^t * 5^j := by
    calc
      (2 : ℕ)^j ≤ 5^j := Nat.pow_le_pow_left (by decide) _
      _ ≤ 2^t * 5^j := le_mul_of_one_le_left (Nat.zero_le _) (one_le_pow₀ (by decide))
  have hmem {e : ℕ} (he : 1 ≤ e) (hpow : (2 : ℕ)^e ≤ cfg.cutoff + 1) : e ∈ indices := by
    have hlog := (Nat.le_log2 (by omega : cfg.cutoff + 1 ≠ 0)).mpr hpow
    exact List.mem_map.mpr ⟨e - 1, List.mem_range.mpr (by omega), by omega⟩
  have htmem := hmem ht (htprod.trans hcut)
  have hjmem := hmem hj (hjprod.trans hcut)
  have hpass : (t + j) % 2 = 1 ∧ 2 ^ t * 5 ^ j ≤ cfg.cutoff + 1 :=
    ⟨Nat.odd_iff.mp hodd, hcut⟩
  exact List.mem_flatMap.mpr ⟨t, htmem,
    List.mem_map.mpr ⟨j, List.mem_filter.mpr ⟨hjmem, decide_eq_true hpass⟩, rfl⟩⟩

theorem checkedShapeMass_cast (cfg : CapConfig) :
    (checkedShapeMass cfg : ℝ) =
      ∑ z ∈ (checkedShapeIndices cfg).toFinset, leafReciprocal z := by
  rw [List.sum_toFinset _ (checkedShapeIndices_nodup cfg)]
  simp [checkedShapeMass, List.map_map, Function.comp_def, leafReciprocal, one_div]

private theorem non_mersenne_correction_lt_one (cfg : CapConfig) (hX : 0 < cfg.cutoff) :
    2 * ((cfg.cutoff : ℝ) + 2) / cfg.cutoff *
      (7 / 72 - ∑ z ∈ (checkedShapeIndices cfg).toFinset, leafReciprocal z) < 1 := by
  have hX' : (1 : ℝ) ≤ (cfg.cutoff : ℝ) := by exact_mod_cast hX
  have hXp : (0 : ℝ) < cfg.cutoff := by linarith
  have hC : 2 * ((cfg.cutoff : ℝ) + 2) / cfg.cutoff ≤ 6 :=
    (div_le_iff₀ hXp).2 (by linarith)
  have hCn : 0 ≤ 2 * ((cfg.cutoff : ℝ) + 2) / cfg.cutoff := by positivity
  have hs : 0 ≤ ∑ z ∈ (checkedShapeIndices cfg).toFinset, leafReciprocal z :=
    Finset.sum_nonneg fun z _ => by unfold leafReciprocal; positivity
  calc
    _ ≤ 2 * ((cfg.cutoff : ℝ) + 2) / cfg.cutoff * (7 / 72) :=
      mul_le_mul_of_nonneg_left (by linarith) hCn
    _ ≤ 6 * (7 / 72 : ℝ) := mul_le_mul_of_nonneg_right hC (by norm_num)
    _ < 1 := by norm_num

theorem large_mersenne_caps_le_config (cfg : CapConfig) (hcfg : TailCutoffCorrect cfg)
    (S : Finset ℕ) (t : ℕ → ℕ) (hlarge : ∀ p ∈ S, cfg.cutoff < p)
    (hshape : ∀ p ∈ S, p + 1 = 2 ^ t p) (hthree : ∀ p ∈ S, p % 3 = 1) :
    (∏ p ∈ S, basicCap p : ℝ) ≤ (mersenneTail cfg : ℝ) := by
  simpa [mersenneTail] using
    large_mersenne_caps_le S t hcfg.cutoff_pos hcfg.first_ge hcfg.first_odd hcfg.previous_le
      hlarge hshape hthree

theorem large_non_mersenne_caps_le_config (cfg : CapConfig) (hX : 0 < cfg.cutoff)
    (S : Finset ℕ) (profile : ℕ → ℕ × ℕ) (hlarge : ∀ p ∈ S, cfg.cutoff < p)
    (hprofile : ∀ p ∈ S, 1 ≤ (profile p).1 ∧ 1 ≤ (profile p).2 ∧
      p + 1 = 2 ^ (profile p).1 * 5 ^ (profile p).2)
    (hthree : ∀ p ∈ S, p % 3 = 1) :
    (∏ p ∈ S, basicCap p : ℝ) ≤ (nonMersenneTail cfg : ℝ) := by
  classical
  let checked := (checkedShapeIndices cfg).toFinset
  let shapes := S.image profile
  have hvalid : ∀ z ∈ shapes, 1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2) ∧
      cfg.cutoff + 2 ≤ 2^z.1 * 5^z.2 := by
    intro z hz
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨ht, hj, he⟩ := hprofile p hp
    refine ⟨ht, hj, odd_shape_of_mod_three (hthree p hp) he, ?_⟩
    have hp' := hlarge p hp
    omega
  have hchecked : ∀ z ∈ checked, 1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2) ∧
      2^z.1 * 5^z.2 ≤ cfg.cutoff + 1 :=
    fun _ h => checkedShapeIndices_valid cfg (List.mem_toFinset.mp h)
  have hdis : Disjoint shapes checked := by
    refine Finset.disjoint_left.mpr ?_
    intro z hz hc
    have hl := (hvalid z hz).2.2.2
    have hs := (hchecked z hc).2.2.2
    omega
  have hshape : ∀ z ∈ shapes ∪ checked, 1 ≤ z.1 ∧ 1 ≤ z.2 ∧ Odd (z.1 + z.2) := by
    intro z hz
    rcases Finset.mem_union.mp hz with hs | hc
    · exact ⟨(hvalid z hs).1, (hvalid z hs).2.1, (hvalid z hs).2.2.1⟩
    · exact ⟨(hchecked z hc).1, (hchecked z hc).2.1, (hchecked z hc).2.2.1⟩
  have hinj : ∀ p ∈ S, ∀ q ∈ S, profile p = profile q → p = q := by
    intro p hp q hq he
    have hp' := (hprofile p hp).2.2
    have hq' := (hprofile q hq).2.2
    rw [he] at hp'
    omega
  calc
    _ = ∏ p ∈ S, (basicCap (2 ^ (profile p).1 * 5 ^ (profile p).2 - 1) : ℝ) := by
      refine Finset.prod_congr rfl fun p hp => ?_
      congr 1
      have he := (hprofile p hp).2.2
      omega
    _ = ∏ z ∈ shapes, (basicCap (2 ^ z.1 * 5 ^ z.2 - 1) : ℝ) := by
      rw [show shapes = S.image profile by rfl, Finset.prod_image hinj]
    _ ≤ 1 / (1 - 2 * ((cfg.cutoff : ℝ) + 2) / cfg.cutoff *
          (7 / 72 - ∑ z ∈ checked, leafReciprocal z)) :=
      large_non_mersenne_caps_le shapes checked hX hdis hshape
        (fun z hz => (hvalid z hz).2.2.2) (non_mersenne_correction_lt_one cfg hX)
    _ = (nonMersenneTail cfg : ℝ) := by
      simp [nonMersenneTail, outsideCap, checked, checkedShapeMass_cast, mul_div_assoc]

theorem one_le_mersenneTail (cfg : CapConfig) (hcfg : TailCutoffCorrect cfg) :
    (1 : ℚ) ≤ mersenneTail cfg := by
  have h := large_mersenne_caps_le_config cfg hcfg ∅ id (by simp) (by simp) (by simp)
  have hr : (1 : ℝ) ≤ (mersenneTail cfg : ℝ) := by simpa using h
  exact_mod_cast hr

theorem one_le_nonMersenneTail (cfg : CapConfig) (hX : 0 < cfg.cutoff) :
    (1 : ℚ) ≤ nonMersenneTail cfg := by
  have h := large_non_mersenne_caps_le_config cfg hX ∅ (fun _ => (0, 0))
    (by simp) (by simp) (by simp)
  have hr : (1 : ℝ) ≤ (nonMersenneTail cfg : ℝ) := by simpa using h
  exact_mod_cast hr

/-- A prime above the core whose successor spends no factor of three is one modulo three. -/
theorem mod_three_one_of_free_cost {cfg : CapConfig} {p : ℕ}
    (hp : 5 < p) (hprime : p.Prime) (hfree : costs cfg p = (0, 0)) : p % 3 = 1 := by
  have hval : (p + 1).factorization 3 = 0 := congrArg Prod.fst hfree
  have h3p : ¬3 ∣ p := by
    intro hd
    have heq := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 3) hprime).mp hd
    omega
  have h3next : ¬3 ∣ p + 1 := by
    intro hd
    have hp' := ((by decide : Nat.Prime 3).dvd_iff_one_le_factorization
      (by omega : p + 1 ≠ 0)).mp hd
    omega
  omega

private theorem five_factorization_of_shape {p t j : ℕ} (hshape : p + 1 = 2 ^ t * 5 ^ j) :
    (p + 1).factorization 5 = j := by
  have h2 : ¬5 ∣ (2 : ℕ) ^ t := fun h =>
    (by decide : ¬ 5 ∣ (2 : ℕ)) ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)
  rw [hshape, Nat.factorization_mul (pow_ne_zero _ (by decide)) (pow_ne_zero _ (by decide)),
    Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd h2, zero_add,
    Nat.factorization_pow_self (by decide : Nat.Prime 5)]

private theorem large_free_leaf_caps_le_real (cfg : CapConfig) (hcfg : TailCutoffCorrect cfg)
    (S : Finset ℕ) (profile : ℕ → ℕ × ℕ) (hlarge : ∀ p ∈ S, cfg.cutoff < p)
    (hprime : ∀ p ∈ S, 5 < p ∧ p.Prime) (hfree : ∀ p ∈ S, costs cfg p = (0, 0))
    (hprofile : ∀ p ∈ S, 1 ≤ (profile p).1 ∧ p + 1 = 2 ^ (profile p).1 * 5 ^ (profile p).2) :
    (∏ p ∈ S, basicCap p : ℝ) ≤
      ((mersenneTail cfg * (if cfg.remainingFive.isNone then nonMersenneTail cfg else 1) : ℚ) : ℝ) := by
  classical
  let isMersenne := fun p => (profile p).2 = 0
  let mersennes := S.filter isMersenne
  let others := S.filter fun p => ¬ isMersenne p
  have hthree : ∀ p ∈ S, p % 3 = 1 := fun p hp =>
    mod_three_one_of_free_cost (hprime p hp).1 (hprime p hp).2 (hfree p hp)
  have hM : (∏ p ∈ mersennes, basicCap p : ℝ) ≤ (mersenneTail cfg : ℝ) := by
    refine large_mersenne_caps_le_config cfg hcfg mersennes (fun p => (profile p).1)
      (fun p hp => hlarge p (Finset.mem_filter.mp hp).1) ?_
      (fun p hp => hthree p (Finset.mem_filter.mp hp).1)
    intro p hp
    obtain ⟨hpS, hz⟩ := Finset.mem_filter.mp hp
    have he := (hprofile p hpS).2
    change (profile p).2 = 0 at hz
    simpa [hz] using he
  cases hfive : cfg.remainingFive with
  | some budget =>
    have hsubset : S ⊆ mersennes := by
      intro p hp
      have hval : (p + 1).factorization 5 = 0 := by
        simpa [costs, hfive] using congrArg Prod.snd (hfree p hp)
      have hshape := five_factorization_of_shape (hprofile p hp).2
      exact Finset.mem_filter.mpr ⟨hp, hshape.symm.trans hval⟩
    have he : mersennes = S := Finset.Subset.antisymm (Finset.filter_subset ..) hsubset
    simpa [he, hfive] using hM
  | none =>
    have hN : (∏ p ∈ others, basicCap p : ℝ) ≤ (nonMersenneTail cfg : ℝ) := by
      refine large_non_mersenne_caps_le_config cfg hcfg.cutoff_pos others profile
        (fun p hp => hlarge p (Finset.mem_filter.mp hp).1) ?_
        (fun p hp => hthree p (Finset.mem_filter.mp hp).1)
      intro p hp
      obtain ⟨hpS, hn⟩ := Finset.mem_filter.mp hp
      have hj : 1 ≤ (profile p).2 := by
        change ¬ (profile p).2 = 0 at hn
        omega
      exact ⟨(hprofile p hpS).1, hj, (hprofile p hpS).2⟩
    have hsplit : (∏ p ∈ mersennes, basicCap p : ℝ) * (∏ p ∈ others, basicCap p : ℝ) =
        ∏ p ∈ S, basicCap p := by
      exact Finset.prod_filter_mul_prod_filter_not S isMersenne basicCap
    have hO : 0 ≤ (∏ p ∈ others, basicCap p : ℝ) := by
      refine Finset.prod_nonneg fun p hp => ?_
      have hp' := hlarge p (Finset.mem_filter.mp hp).1
      have hpn : 1 ≤ p := by omega
      have hpr : (1 : ℝ) ≤ p := by exact_mod_cast hpn
      unfold basicCap
      positivity
    have hMn : 0 ≤ (mersenneTail cfg : ℝ) := by
      exact_mod_cast zero_le_one.trans (one_le_mersenneTail cfg hcfg)
    rw [← hsplit]
    simpa [hfive] using mul_le_mul hM hN hO hMn

/-- An actual finite set of uncharged large leaves is bounded by the executable tails. -/
theorem large_free_leaf_caps_le (cfg : CapConfig) (hcfg : TailCutoffCorrect cfg)
    (S : Finset ℕ) (profile : ℕ → ℕ × ℕ) (hlarge : ∀ p ∈ S, cfg.cutoff < p)
    (hprime : ∀ p ∈ S, 5 < p ∧ p.Prime) (hfree : ∀ p ∈ S, costs cfg p = (0, 0))
    (hprofile : ∀ p ∈ S, 1 ≤ (profile p).1 ∧ p + 1 = 2 ^ (profile p).1 * 5 ^ (profile p).2) :
    (∏ p ∈ S, basicCap p : ℚ) ≤
      mersenneTail cfg * (if cfg.remainingFive.isNone then nonMersenneTail cfg else 1) := by
  have he : ((∏ p ∈ S, basicCap p : ℚ) : ℝ) = (∏ p ∈ S, basicCap p : ℝ) := by
    simp [basicCap]
  have hmain := large_free_leaf_caps_le_real cfg hcfg S profile hlarge hprime hfree hprofile
  rw [← he] at hmain
  exact_mod_cast hmain

#print axioms large_free_leaf_caps_le

end Erdos1052FixedCore
