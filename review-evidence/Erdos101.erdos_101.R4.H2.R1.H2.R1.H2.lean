import OMAReductions.R_Erdos101_erdos_101_R4_H2_R1_H2_R1
import Mathlib

/-!
# Counterexample to the three-focus sparsity step of Erdős 101

For each of the `3 * m` secants between the three fixed anchors and `m` witnesses,
insert two fresh points on that secant. At each insertion, avoid every other line
through two existing points. This gives the three-focus incidences in `7 * m + 3`
points and keeps every line at four points or fewer.
-/

namespace OMA.Erdos101Geometry

abbrev Point := EuclideanSpace ℝ (Fin 2)
abbrev Line := AffineSubspace ℝ Point

theorem line_inter_subsingleton {a b c d : Point}
    (h : line[ℝ, a, b] ≠ line[ℝ, c, d]) :
    ((↑(line[ℝ, a, b]) : Set Point) ∩ ↑(line[ℝ, c, d])).Subsingleton := by
  intro x hx y hy
  by_contra hxy
  exact h ((affineSpan_pair_eq_of_mem_of_mem_of_ne hx.1 hy.1 hxy).symm.trans
    (affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hxy))

theorem line_infinite {a b : Point} (hab : a ≠ b) :
    (↑(line[ℝ, a, b]) : Set Point).Infinite := by
  apply (Set.infinite_range_of_injective (AffineMap.lineMap_injective ℝ hab)).mono
  rintro _ ⟨r, rfl⟩
  exact AffineMap.lineMap_mem_affineSpan_pair r a b

/-- A line through distinct points contains a new point avoiding any finite family of other lines. -/
theorem exists_on_line_avoiding {a b : Point} (hab : a ≠ b)
    {bad : Set Point} (hbad : bad.Finite) {lines : Set Line} (hLines : lines.Finite)
    (hPair : ∀ L ∈ lines, ∃ c d : Point, L = line[ℝ, c, d])
    (hOther : line[ℝ, a, b] ∉ lines) :
    ∃ x ∈ line[ℝ, a, b], x ∉ bad ∧ ∀ L ∈ lines, x ∉ L := by
  let blocked : Set Point := ⋃ L ∈ lines, (↑(line[ℝ, a, b]) : Set Point) ∩ ↑L
  have hBlocked : blocked.Finite := by
    apply hLines.biUnion
    intro L hL
    obtain ⟨c, d, rfl⟩ := hPair L hL
    exact (line_inter_subsingleton (a := a) (b := b) (c := c) (d := d)
      (fun h => hOther (h.symm ▸ hL))).finite
  obtain ⟨x, hx, hxOut⟩ := (line_infinite hab).exists_notMem_finite (hbad.union hBlocked)
  refine ⟨x, hx, fun hxBad => hxOut (Or.inl hxBad), ?_⟩
  intro L hL hxL
  apply hxOut
  exact Or.inr (Set.mem_iUnion₂.mpr ⟨L, hL, hx, hxL⟩)

noncomputable def horizontal (y : ℝ) : Line :=
  line[ℝ, (!₂[0, y] : Point), (!₂[1, y] : Point)]

theorem horizontal_second_coord {y : ℝ} {p : Point} (hp : p ∈ horizontal y) : p 1 = y := by
  obtain ⟨r, rfl⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hp
  rw [AffineMap.lineMap_apply_module]
  change (1 - r) * y + r * y = y
  ring

theorem horizontal_injective : Function.Injective horizontal := by
  intro y z hyz
  have hy : (!₂[0, y] : Point) ∈ horizontal y := left_mem_affineSpan_pair _ _ _
  exact horizontal_second_coord (hyz ▸ hy)

/-- A finite family of lines and a finite point set leave points of the plane uncovered. -/
theorem exists_avoiding_lines {bad : Set Point} (hbad : bad.Finite)
    {lines : Set Line} (hLines : lines.Finite)
    (hPair : ∀ L ∈ lines, ∃ c d : Point, L = line[ℝ, c, d]) :
    ∃ x : Point, x ∉ bad ∧ ∀ L ∈ lines, x ∉ L := by
  obtain ⟨_, ⟨y, rfl⟩, hy⟩ :=
    (Set.infinite_range_of_injective horizontal_injective).exists_notMem_finite hLines
  have hab : (!₂[0, y] : Point) ≠ !₂[1, y] := by
    intro h
    exact zero_ne_one (congrArg (fun p : Point => p 0) h)
  obtain ⟨x, _, hx⟩ := exists_on_line_avoiding hab hbad hLines hPair hy
  exact ⟨x, hx⟩

private def pairLines (P : Finset Point) : Set Line :=
  (fun pq : Point × Point => line[ℝ, pq.1, pq.2]) '' ((P : Set Point) ×ˢ (P : Set Point))

private theorem pairLines_finite (P : Finset Point) : (pairLines P).Finite :=
  (P.finite_toSet.prod P.finite_toSet).image _

private theorem mem_pairLines {P : Finset Point} {p q : Point} (hp : p ∈ P) (hq : q ∈ P) :
    line[ℝ, p, q] ∈ pairLines P :=
  ⟨(p, q), ⟨hp, hq⟩, rfl⟩

private theorem pair_of_mem_pairLines {P : Finset Point} {L : Line} (hL : L ∈ pairLines P) :
    ∃ c d : Point, L = line[ℝ, c, d] := by
  obtain ⟨⟨c, d⟩, _, rfl⟩ := hL
  exact ⟨c, d, rfl⟩

theorem fresh_on_line (P : Finset Point) {a b : Point} (hab : a ≠ b) :
    ∃ x ∈ line[ℝ, a, b], x ∉ P ∧
      ∀ p ∈ P, ∀ q ∈ P, p ≠ q → line[ℝ, p, q] ≠ line[ℝ, a, b] → x ∉ line[ℝ, p, q] := by
  let lines := pairLines P \ {line[ℝ, a, b]}
  have hLines : lines.Finite := (pairLines_finite P).sdiff
  obtain ⟨x, hx, hxP, hxLines⟩ := exists_on_line_avoiding hab P.finite_toSet hLines
    (fun L hL => pair_of_mem_pairLines hL.1) (by simp [lines])
  refine ⟨x, hx, hxP, ?_⟩
  intro p hp q hq _ hpq
  exact hxLines _ ⟨mem_pairLines hp hq, fun h => hpq (Set.mem_singleton_iff.mp h)⟩

theorem fresh_off_pair_lines (P : Finset Point) :
    ∃ x : Point, x ∉ P ∧ ∀ p ∈ P, ∀ q ∈ P, p ≠ q → x ∉ line[ℝ, p, q] := by
  obtain ⟨x, hxP, hxLines⟩ := exists_avoiding_lines P.finite_toSet (pairLines_finite P)
    (fun _ hL => pair_of_mem_pairLines hL)
  exact ⟨x, hxP, fun _ hp _ hq _ => hxLines _ (mem_pairLines hp hq)⟩

noncomputable def anchorX : Point := EuclideanSpace.single 0 (1 : ℝ)
noncomputable def anchorY : Point := EuclideanSpace.single 1 (1 : ℝ)

@[simp] theorem anchorX_x : anchorX 0 = 1 := by simp [anchorX, EuclideanSpace.single]
@[simp] theorem anchorX_y : anchorX 1 = 0 := by simp [anchorX, EuclideanSpace.single]
@[simp] theorem anchorY_x : anchorY 0 = 0 := by simp [anchorY, EuclideanSpace.single]
@[simp] theorem anchorY_y : anchorY 1 = 1 := by simp [anchorY, EuclideanSpace.single]

private theorem origin_ne_anchorX : (0 : Point) ≠ anchorX := by
  intro h
  have h₀ := congrArg (fun p : Point => p 0) h
  simp at h₀

private theorem origin_ne_anchorY : (0 : Point) ≠ anchorY := by
  intro h
  have h₁ := congrArg (fun p : Point => p 1) h
  simp at h₁

private theorem anchorX_ne_anchorY : anchorX ≠ anchorY := by
  intro h
  have h₀ := congrArg (fun p : Point => p 0) h
  simp at h₀

noncomputable def anchors : Finset Point := by
  classical
  exact {0, anchorX, anchorY}

@[simp] theorem zero_mem_anchors : (0 : Point) ∈ anchors := by simp [anchors]
@[simp] theorem anchorX_mem_anchors : anchorX ∈ anchors := by simp [anchors]
@[simp] theorem anchorY_mem_anchors : anchorY ∈ anchors := by simp [anchors]

theorem anchors_card : anchors.card = 3 := by
  classical
  simp [anchors, Finset.card_insert_of_notMem, origin_ne_anchorX, origin_ne_anchorY,
    anchorX_ne_anchorY]

def LineCap (B : Finset Point) (n : ℕ) : Prop := by
  classical
  exact ∀ a b : Point, (B.filter (· ∈ line[ℝ, a, b])).card ≤ n

private theorem lineCap_insert {P : Finset Point} {x : Point} (hCap : LineCap P 2)
    (hAvoid : ∀ p ∈ P, ∀ q ∈ P, p ≠ q → x ∉ line[ℝ, p, q]) :
    LineCap (insert x P) 2 := by
  classical
  intro a b
  rw [Finset.filter_insert]
  by_cases hx : x ∈ line[ℝ, a, b]
  · rw [if_pos hx]
    have hCard : (P.filter (· ∈ line[ℝ, a, b])).card ≤ 1 := by
      apply Finset.card_le_one_iff.mpr
      intro p q hp hq
      by_contra hpq
      rw [Finset.mem_filter] at hp hq
      have hEq := affineSpan_pair_eq_of_mem_of_mem_of_ne hp.2 hq.2 hpq
      exact hAvoid p hp.1 q hq.1 hpq (hEq.symm ▸ hx)
    exact (Finset.card_insert_le _ _).trans (Nat.succ_le_succ hCard)
  · rw [if_neg hx]
    exact hCap a b

private theorem anchorY_notMem_horizontal : anchorY ∉ line[ℝ, (0 : Point), anchorX] := by
  intro h
  obtain ⟨r, hr⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp h
  have h₁ := congrArg (fun p : Point => p 1) hr
  simp [AffineMap.lineMap_apply_module] at h₁

private theorem anchors_lineCap : LineCap anchors 2 := by
  classical
  intro a b
  let P := anchors.filter (· ∈ line[ℝ, a, b])
  change P.card ≤ 2
  by_contra! h
  have hEq : P = anchors := Finset.eq_of_subset_of_card_le (Finset.filter_subset _ _)
    (by rw [anchors_card]; omega)
  have hMem (x : Point) (hx : x ∈ anchors) : x ∈ line[ℝ, a, b] :=
    (Finset.mem_filter.mp (hEq.symm ▸ hx : x ∈ P)).2
  have hLine := affineSpan_pair_eq_of_mem_of_mem_of_ne
    (hMem 0 zero_mem_anchors) (hMem anchorX anchorX_mem_anchors) origin_ne_anchorX
  exact anchorY_notMem_horizontal (hLine.symm ▸ hMem anchorY anchorY_mem_anchors)

private theorem exists_base_points (m : ℕ) :
    ∃ B : Finset Point, anchors ⊆ B ∧ B.card = m + 3 ∧ LineCap B 2 := by
  classical
  induction m with
  | zero => exact ⟨anchors, Finset.Subset.refl _, anchors_card, anchors_lineCap⟩
  | succ m ih =>
    obtain ⟨B, hSub, hCard, hCap⟩ := ih
    obtain ⟨x, hx, hAvoid⟩ := fresh_off_pair_lines B
    refine ⟨insert x B, hSub.trans (Finset.subset_insert _ _), ?_, lineCap_insert hCap hAvoid⟩
    rw [Finset.card_insert_of_notMem hx, hCard]

private theorem mem_vertical_of_x_eq_zero {p : Point} (h : p 0 = 0) :
    p ∈ line[ℝ, (0 : Point), anchorY] := by
  apply mem_affineSpan_pair_iff_exists_lineMap_eq.mpr
  refine ⟨p 1, ?_⟩
  apply PiLp.ext
  intro i
  fin_cases i <;> simp [AffineMap.lineMap_apply_module, h]

private theorem mem_horizontal_of_y_eq_zero {p : Point} (h : p 1 = 0) :
    p ∈ line[ℝ, (0 : Point), anchorX] := by
  apply mem_affineSpan_pair_iff_exists_lineMap_eq.mpr
  refine ⟨p 0, ?_⟩
  apply PiLp.ext
  intro i
  fin_cases i <;> simp [AffineMap.lineMap_apply_module, h]

private theorem mem_diagonal_of_sum_eq_one {p : Point} (h : p 0 + p 1 = 1) :
    p ∈ line[ℝ, anchorX, anchorY] := by
  apply mem_affineSpan_pair_iff_exists_lineMap_eq.mpr
  refine ⟨p 1, ?_⟩
  apply PiLp.ext
  intro i
  fin_cases i
  · rw [AffineMap.lineMap_apply_module]
    change (1 - p 1) * anchorX 0 + p 1 * anchorY 0 = p 0
    simp only [anchorX_x, anchorY_x, mul_one, mul_zero, add_zero]
    linarith
  · simp [AffineMap.lineMap_apply_module]

private theorem avoids_anchor_line {B : Finset Point} (hSub : anchors ⊆ B)
    (hCap : LineCap B 2) {a b w : Point} (ha : a ∈ anchors) (hb : b ∈ anchors)
    (hab : a ≠ b) (hw : w ∈ B \ anchors) : w ∉ line[ℝ, a, b] := by
  classical
  have hwB := (Finset.mem_sdiff.mp hw).1
  have hwa : w ≠ a := fun h => (Finset.mem_sdiff.mp hw).2 (h.symm ▸ ha)
  have hwb : w ≠ b := fun h => (Finset.mem_sdiff.mp hw).2 (h.symm ▸ hb)
  intro h
  have hSubset : ({w, a, b} : Finset Point) ⊆ B.filter (· ∈ line[ℝ, a, b]) := by
    refine Finset.insert_subset ?_ (Finset.insert_subset ?_ ?_)
    · exact Finset.mem_filter.mpr ⟨hwB, h⟩
    · exact Finset.mem_filter.mpr ⟨hSub ha, left_mem_affineSpan_pair _ _ _⟩
    · exact Finset.singleton_subset_iff.mpr (Finset.mem_filter.mpr
        ⟨hSub hb, right_mem_affineSpan_pair _ _ _⟩)
  have hThree : ({w, a, b} : Finset Point).card = 3 := by
    simp [Finset.card_insert_of_notMem, hwa, hwb, hab]
  have hCard := Finset.card_le_card hSubset
  rw [hThree] at hCard
  exact (by decide : ¬ 3 ≤ 2) (hCard.trans (hCap a b))

/-- A triangle and any prescribed number of further points in general position. -/
theorem exists_three_foci_base (m : ℕ) :
    ∃ B W : Finset Point, anchors ⊆ B ∧ W ⊆ B ∧ Disjoint anchors W ∧
      B.card = m + 3 ∧ W.card = m ∧ LineCap B 2 ∧
      ∀ w ∈ W, w 0 ≠ 0 ∧ w 1 ≠ 0 ∧ w 0 + w 1 ≠ 1 := by
  classical
  obtain ⟨B, hSub, hCard, hCap⟩ := exists_base_points m
  refine ⟨B, B \ anchors, hSub, Finset.sdiff_subset, ?_, hCard, ?_, hCap, ?_⟩
  · exact Finset.disjoint_left.mpr fun _ hx hw => (Finset.mem_sdiff.mp hw).2 hx
  · rw [Finset.card_sdiff_of_subset hSub, hCard, anchors_card]
    omega
  · intro w hw
    exact ⟨fun h => avoids_anchor_line hSub hCap zero_mem_anchors anchorY_mem_anchors
      origin_ne_anchorY hw (mem_vertical_of_x_eq_zero h),
      fun h => avoids_anchor_line hSub hCap zero_mem_anchors anchorX_mem_anchors
        origin_ne_anchorX hw (mem_horizontal_of_y_eq_zero h),
      fun h => avoids_anchor_line hSub hCap anchorX_mem_anchors anchorY_mem_anchors
        anchorX_ne_anchorY hw (mem_diagonal_of_sum_eq_one h)⟩

/-- Disjoint parts of a general-position set determine different lines for different pairs. -/
theorem pairline_eq_implies_points {B A W : Finset Point} (hCap : LineCap B 2)
    (hA : A ⊆ B) (hW : W ⊆ B) (hDisj : Disjoint A W)
    {a u a' u' : Point} (ha : a ∈ A) (hu : u ∈ W) (ha' : a' ∈ A) (hu' : u' ∈ W)
    (hLine : line[ℝ, a, u] = line[ℝ, a', u']) : a = a' ∧ u = u' := by
  classical
  have hau : a ≠ u := fun h => Finset.disjoint_left.mp hDisj ha (h.symm ▸ hu)
  let P := B.filter (· ∈ line[ℝ, a, u])
  have hSub : ({a, u} : Finset Point) ⊆ P := by
    exact Finset.insert_subset
      (Finset.mem_filter.mpr ⟨hA ha, left_mem_affineSpan_pair _ _ _⟩)
      (Finset.singleton_subset_iff.mpr
        (Finset.mem_filter.mpr ⟨hW hu, right_mem_affineSpan_pair _ _ _⟩))
  have hEq : ({a, u} : Finset Point) = P := Finset.eq_of_subset_of_card_le hSub
    (by simpa [Finset.card_insert_of_notMem, hau, P] using hCap a u)
  have hMem (x : Point) (hxB : x ∈ B) (hxL : x ∈ line[ℝ, a', u']) : x = a ∨ x = u := by
    have hxP : x ∈ P := Finset.mem_filter.mpr ⟨hxB, hLine.symm ▸ hxL⟩
    simpa only [← hEq, Finset.mem_insert, Finset.mem_singleton] using hxP
  have haCases := hMem a' (hA ha') (left_mem_affineSpan_pair _ _ _)
  have huCases := hMem u' (hW hu') (right_mem_affineSpan_pair _ _ _)
  exact ⟨(haCases.resolve_right fun h => Finset.disjoint_left.mp hDisj ha' (h.symm ▸ hu)).symm,
    (huCases.resolve_left fun h => Finset.disjoint_left.mp hDisj ha (h ▸ hu')).symm⟩

end OMA.Erdos101Geometry

open scoped Affine

namespace Erdos101ThreeFoci

abbrev Pt := EuclideanSpace ℝ (Fin 2)

abbrev Line := AffineSubspace ℝ Pt

noncomputable def linePoints (P : Finset Pt) (L : Line) : Finset Pt := by
  classical
  exact P.filter (· ∈ L)

@[simp] theorem mem_linePoints {P : Finset Pt} {L : Line} {x : Pt} :
    x ∈ linePoints P L ↔ x ∈ P ∧ x ∈ L := by
  classical
  simp [linePoints]

theorem linePoints_mono {P P' : Finset Pt} (h : P ⊆ P') (L : Line) :
    linePoints P L ⊆ linePoints P' L := by
  intro x hx
  exact mem_linePoints.mpr ⟨h (mem_linePoints.mp hx).1, (mem_linePoints.mp hx).2⟩

theorem linePoints_insert (P : Finset Pt) (L : Line) (x : Pt) :
    (linePoints (insert x P) L).card ≤ (linePoints P L).card + 1 := by
  classical
  unfold linePoints
  rw [Finset.filter_insert]
  split_ifs
  · exact Finset.card_insert_le _ _
  · omega

theorem linePoints_insert_of_notMem (P : Finset Pt) {L : Line} {x : Pt}
    (hx : x ∉ L) : linePoints (insert x P) L = linePoints P L := by
  classical
  simp [linePoints, Finset.filter_insert, hx]

theorem linePoints_le_one_of_avoids_pairs (P : Finset Pt) {a b : Pt}
    (havoid : ∀ p ∈ P, ∀ q ∈ P, p ≠ q → line[ℝ, p, q] ≠ line[ℝ, a, b]) :
    (linePoints P line[ℝ, a, b]).card ≤ 1 := by
  apply Finset.card_le_one_iff.mpr
  intro p q hp hq
  by_contra hne
  rw [mem_linePoints] at hp hq
  exact havoid p hp.1 q hq.1 hne (affineSpan_pair_eq_of_mem_of_mem_of_ne hp.2 hq.2 hne)

def FreshOnLine : Prop :=
  ∀ P : Finset Pt, ∀ a b : Pt, a ≠ b →
    ∃ x ∈ line[ℝ, a, b], x ∉ P ∧
      ∀ p ∈ P, ∀ q ∈ P, p ≠ q → line[ℝ, p, q] ≠ line[ℝ, a, b] → x ∉ line[ℝ, p, q]

noncomputable def tasksOn {ι : Type*} (s : Finset ι) (u v : ι → Pt) (L : Line) : Finset ι := by
  classical
  exact s.filter (fun i => line[ℝ, u i, v i] = L)

@[simp] theorem mem_tasksOn {ι : Type*} {s : Finset ι} {u v : ι → Pt} {L : Line} {i : ι} :
    i ∈ tasksOn s u v L ↔ i ∈ s ∧ line[ℝ, u i, v i] = L := by
  classical
  simp [tasksOn]

theorem tasksOn_insert {ι : Type*} [DecidableEq ι] (s : Finset ι) (i : ι)
    (u v : ι → Pt) (L : Line) :
    tasksOn (insert i s) u v L = (by
      classical
      exact if line[ℝ, u i, v i] = L then insert i (tasksOn s u v L) else tasksOn s u v L) := by
  classical
  ext j
  by_cases hL : line[ℝ, u i, v i] = L
  · simp only [if_pos hL, mem_tasksOn, Finset.mem_insert]
    aesop
  · simp only [if_neg hL, mem_tasksOn, Finset.mem_insert]
    aesop

noncomputable def extendSet {ι : Type*} (B : Finset Pt) (s : Finset ι) (f : ι → Pt) : Finset Pt := by
  classical
  exact B ∪ s.image f

theorem extend_along_lines {ι : Type*} (fresh : FreshOnLine)
    (B : Finset Pt) (s : Finset ι) (u v : ι → Pt) (hne : ∀ i, u i ≠ v i)
    (hB : ∀ a b : Pt, (linePoints B line[ℝ, a, b]).card ≤ 2) :
    ∃ f : ι → Pt, Set.InjOn f (s : Set ι) ∧
      (∀ i ∈ s, f i ∉ B ∧ f i ∈ line[ℝ, u i, v i]) ∧
      ∀ a b : Pt, (linePoints (extendSet B s f) line[ℝ, a, b]).card ≤
        2 + (tasksOn s u v line[ℝ, a, b]).card := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨fun _ => 0, by simp, by simp, ?_⟩
    simpa [extendSet, tasksOn] using hB
  | @insert i s hi ih =>
    obtain ⟨f, hf_inj, hf_on, hf_count⟩ := ih
    let P := extendSet B s f
    obtain ⟨x, hx_on, hx_fresh, hx_avoid⟩ := fresh P (u i) (v i) (hne i)
    have hxB : x ∉ B := fun hx => hx_fresh (Finset.mem_union_left _ hx)
    have hxImage : x ∉ s.image f := fun hx => hx_fresh (Finset.mem_union_right _ hx)
    let g := Function.update f i x
    have hgi : g i = x := Function.update_self i x f
    have hg_other (j : ι) (hj : j ∈ s) : g j = f j := by
      have hji : j ≠ i := fun h => hi (h ▸ hj)
      exact Function.update_of_ne hji x f
    have hg_image : (insert i s).image g = insert x (s.image f) := by
      rw [Finset.image_insert, hgi]
      exact congrArg (insert x) (Finset.image_congr hg_other)
    have hg_union : extendSet B (insert i s) g = insert x P := by
      simp [extendSet, P, hg_image, Finset.union_insert]
    refine ⟨g, ?_, ?_, ?_⟩
    · intro j hj k hk hjk
      change j ∈ insert i s at hj
      change k ∈ insert i s at hk
      rcases Finset.mem_insert.mp hj with hji | hjs
      · subst j
        rcases Finset.mem_insert.mp hk with hki | hks
        · exact hki.symm
        · rw [hgi, hg_other k hks] at hjk
          exact False.elim (hxImage (Finset.mem_image.mpr ⟨k, hks, hjk.symm⟩))
      · rcases Finset.mem_insert.mp hk with hki | hks
        · subst k
          rw [hg_other j hjs, hgi] at hjk
          exact False.elim (hxImage (Finset.mem_image.mpr ⟨j, hjs, hjk⟩))
        · exact hf_inj hjs hks ((hg_other j hjs).symm.trans (hjk.trans (hg_other k hks)))
    · intro j hj
      rcases Finset.mem_insert.mp hj with hji | hjs
      · subst j
        rw [hgi]
        exact ⟨hxB, hx_on⟩
      · rw [hg_other j hjs]
        exact hf_on j hjs
    · intro a b
      rw [hg_union, tasksOn_insert]
      have hiT : i ∉ tasksOn s u v line[ℝ, a, b] := fun h => hi (mem_tasksOn.mp h).1
      by_cases hL : line[ℝ, u i, v i] = line[ℝ, a, b]
      · rw [if_pos hL, Finset.card_insert_of_notMem hiT]
        apply (linePoints_insert P line[ℝ, a, b] x).trans
        have hcount := hf_count a b
        change (linePoints P line[ℝ, a, b]).card ≤ _ at hcount
        omega
      · rw [if_neg hL]
        by_cases hx : x ∈ line[ℝ, a, b]
        · have hc := linePoints_le_one_of_avoids_pairs P (a := a) (b := b)
            (fun p hp q hq hpq h => hx_avoid p hp q hq hpq
              (fun h' => hL (h'.symm.trans h)) (by rwa [h]))
          exact (linePoints_insert P line[ℝ, a, b] x).trans (by omega)
        · rw [linePoints_insert_of_notMem P hx]
          exact hf_count a b

end Erdos101ThreeFoci

namespace Erdos101ThreeFoci

theorem linePoints_ncard (V : Finset Pt) (L : Line) :
    ((L : Set Pt) ∩ (V : Set Pt)).ncard = (linePoints V L).card := by
  rw [← Set.ncard_coe_finset]
  congr 1
  ext x
  simp only [Set.mem_inter_iff, Finset.mem_coe, mem_linePoints]
  exact and_comm

theorem nonCollinear_of_lineCap {V : Finset Pt}
    (hV : ∀ a b, (linePoints V line[ℝ, a, b]).card ≤ 4) :
    EuclideanGeometry.NonCollinearFor 5 (V : Set Pt) := by
  classical
  intro S hSV hSf hSc hCol
  have hS : S ⊆ (V : Set Pt) := hSV
  let T := hSf.toFinset
  have hT : T.card = 5 := by simpa [T, Set.ncard_eq_toFinset_card _ hSf] using hSc
  obtain ⟨a, b, ha, hb, hab⟩ := Finset.one_lt_card_iff.mp (show 1 < T.card by omega)
  have haS : a ∈ S := by simpa [T] using ha
  have hbS : b ∈ S := by simpa [T] using hb
  have hc : T ⊆ linePoints V line[ℝ, a, b] := by
    intro p hp
    have hpS : p ∈ S := by simpa [T] using hp
    exact mem_linePoints.mpr ⟨hS hpS, hCol.mem_affineSpan_of_mem_of_ne haS hbS hpS hab⟩
  have := Finset.card_le_card hc
  have := hV a b
  omega

theorem secant_unique {A W B : Finset Pt} (hAB : A ⊆ B) (hWB : W ⊆ B)
    (hAW : Disjoint A W) (hB : ∀ a b, (linePoints B line[ℝ, a, b]).card ≤ 2)
    {a a' : A} {w w' : W} (h : line[ℝ, (a : Pt), (w : Pt)] = line[ℝ, (a' : Pt), (w' : Pt)]) :
    a = a' ∧ w = w' := by
  classical
  have hNotW (p : A) (q : W) : (p : Pt) ≠ (q : Pt) := by
    intro hpq
    exact Finset.disjoint_left.mp hAW p.property (hpq ▸ q.property)
  let L := line[ℝ, (a : Pt), (w : Pt)]
  have hPair : ({(a : Pt), (w : Pt)} : Finset Pt) ⊆ linePoints B L := by
    intro x hx
    rcases Finset.mem_insert.mp hx with hxa | hxw
    · subst x
      exact mem_linePoints.mpr ⟨hAB a.property, left_mem_affineSpan_pair _ _ _⟩
    · rw [Finset.mem_singleton] at hxw
      subst x
      exact mem_linePoints.mpr ⟨hWB w.property, right_mem_affineSpan_pair _ _ _⟩
  have hPairCard : ({(a : Pt), (w : Pt)} : Finset Pt).card = 2 := by simp [hNotW a w]
  have hEq : ({(a : Pt), (w : Pt)} : Finset Pt) = linePoints B L := by
    refine Finset.eq_of_subset_of_card_le hPair ?_
    rw [hPairCard]
    exact hB a w
  have ha' : (a' : Pt) ∈ linePoints B L := by
    refine mem_linePoints.mpr ⟨hAB a'.property, ?_⟩
    change (a' : Pt) ∈ line[ℝ, (a : Pt), (w : Pt)]
    rw [h]
    exact left_mem_affineSpan_pair _ _ _
  have hw' : (w' : Pt) ∈ linePoints B L := by
    refine mem_linePoints.mpr ⟨hWB w'.property, ?_⟩
    change (w' : Pt) ∈ line[ℝ, (a : Pt), (w : Pt)]
    rw [h]
    exact right_mem_affineSpan_pair _ _ _
  rw [← hEq, Finset.mem_insert, Finset.mem_singleton] at ha' hw'
  exact ⟨Subtype.ext ((ha'.resolve_right (hNotW a' w)).symm),
    Subtype.ext ((hw'.resolve_left (Ne.symm (hNotW a w'))).symm)⟩

structure Configuration where
  V : Finset Pt
  V0 : Finset Pt
  V1 : Finset Pt
  V2 : Finset Pt
  V3 : Finset Pt
  noFive : EuclideanGeometry.NonCollinearFor 5 (V : Set Pt)
  V0_sub : V0 ⊆ V
  V1_sub : V1 ⊆ V
  V2_sub : V2 ⊆ V
  V3_sub : V3 ⊆ V
  dis01 : Disjoint V0 V1
  dis02 : Disjoint V0 V2
  dis03 : Disjoint V0 V3
  dis12 : Disjoint V1 V2
  dis13 : Disjoint V1 V3
  dis23 : Disjoint V2 V3
  zero_mem : (0 : Pt) ∈ V0
  x_mem : (EuclideanSpace.single 0 (1 : ℝ) : Pt) ∈ V0
  y_mem : (EuclideanSpace.single 1 (1 : ℝ) : Pt) ∈ V0
  Q : Finset (Pt × Pt × Pt × Pt)
  incidence : ∀ q ∈ Q, q.1 ∈ V0 ∧ q.2.1 ∈ V1 ∧ q.2.2.1 ∈ V2 ∧ q.2.2.2 ∈ V3 ∧
    line[ℝ, q.1, q.2.1] ∈ EuclideanGeometry.linesWithPointsFor 4 (V : Set Pt) ∧
    q.2.2.1 ∈ line[ℝ, q.1, q.2.1] ∧ q.2.2.2 ∈ line[ℝ, q.1, q.2.1]
  pairUnique : ∀ q ∈ Q, ∀ r ∈ Q,
    (q.1 = r.1 ∧ q.2.1 = r.2.1) ∨ (q.1 = r.1 ∧ q.2.2.1 = r.2.2.1) ∨
      (q.1 = r.1 ∧ q.2.2.2 = r.2.2.2) ∨ (q.2.1 = r.2.1 ∧ q.2.2.1 = r.2.2.1) ∨
      (q.2.1 = r.2.1 ∧ q.2.2.2 = r.2.2.2) ∨ (q.2.2.1 = r.2.2.1 ∧ q.2.2.2 = r.2.2.2) → q = r
  throughAnchors : ∀ w ∈ V2, w 0 ≠ 0 ∧ w 1 ≠ 0 ∧ w 0 + w 1 ≠ 1 ∧
    (∃ q ∈ Q, q.1 = (0 : Pt) ∧ q.2.2.1 = w) ∧
    (∃ q ∈ Q, q.1 = (EuclideanSpace.single 0 (1 : ℝ) : Pt) ∧ q.2.2.1 = w) ∧
    (∃ q ∈ Q, q.1 = (EuclideanSpace.single 1 (1 : ℝ) : Pt) ∧ q.2.2.1 = w)

theorem exists_configuration (fresh : FreshOnLine) (A : Finset Pt)
    (hA : A.card = 3) (hA0 : (0 : Pt) ∈ A)
    (hAx : (EuclideanSpace.single 0 (1 : ℝ) : Pt) ∈ A)
    (hAy : (EuclideanSpace.single 1 (1 : ℝ) : Pt) ∈ A)
    (base : ∀ m : ℕ, ∃ B W : Finset Pt, A ⊆ B ∧ W ⊆ B ∧ Disjoint A W ∧
      B.card = m + 3 ∧ W.card = m ∧ (∀ a b, (linePoints B line[ℝ, a, b]).card ≤ 2) ∧
      ∀ w ∈ W, w 0 ≠ 0 ∧ w 1 ≠ 0 ∧ w 0 + w 1 ≠ 1) :
    ∀ m : ℕ, ∃ S : Configuration, S.V2.card = m ∧ m ≤ S.V.card ∧ S.V.card ≤ 7 * m + 3 := by
  classical
  intro m
  obtain ⟨B, W, hAB, hWB, hAW, hBcard, hWcard, hB, hW⟩ := base m
  let I := A × W
  let T := I × Bool
  let u : T → Pt := fun i => i.1.1
  let v : T → Pt := fun i => i.1.2
  have huv (i : I) : (i.1 : Pt) ≠ (i.2 : Pt) := by
    intro heq
    exact Finset.disjoint_left.mp hAW i.1.property (heq ▸ i.2.property)
  obtain ⟨f, hf_inj, hf_on, hf_count⟩ :=
    extend_along_lines fresh B (Finset.univ : Finset T) u v (fun i => huv i.1) hB
  have finj : Function.Injective f := by
    intro i j hij
    exact hf_inj (by simp) (by simp) hij
  have fon (i : T) : f i ∉ B ∧ f i ∈ line[ℝ, u i, v i] := hf_on i (by simp)
  let V := extendSet B (Finset.univ : Finset T) f
  let V1 : Finset Pt := Finset.univ.image (fun i : I => f (i, false))
  let V3 : Finset Pt := Finset.univ.image (fun i : I => f (i, true))
  have hBV : B ⊆ V := by
    intro x hx
    exact Finset.mem_union_left _ hx
  have hfV (i : T) : f i ∈ V :=
    Finset.mem_union_right _ (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩)
  have hV1V : V1 ⊆ V := by
    intro x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
    exact hfV (i, false)
  have hV3V : V3 ⊆ V := by
    intro x hx
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
    exact hfV (i, true)
  have hDis1 : Disjoint B V1 := Finset.disjoint_left.mpr (by
    intro x hx hy
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hy
    exact (fon (i, false)).1 hx)
  have hDis3 : Disjoint B V3 := Finset.disjoint_left.mpr (by
    intro x hx hy
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hy
    exact (fon (i, true)).1 hx)
  have hDis13 : Disjoint V1 V3 := Finset.disjoint_left.mpr (by
    intro x hx hy
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨j, -, hji⟩ := Finset.mem_image.mp hy
    cases congrArg Prod.snd (finj hji))
  have hVcap (a b : Pt) : (linePoints V line[ℝ, a, b]).card ≤ 4 := by
    have ht : (tasksOn Finset.univ u v line[ℝ, a, b]).card ≤ Fintype.card Bool := by
      rw [← Finset.card_univ]
      apply Finset.card_le_card_of_injOn (fun i : T => i.2)
      · intro i hi
        simp
      · intro i hi j hj hij
        have hl := (mem_tasksOn.mp hi).2.trans (mem_tasksOn.mp hj).2.symm
        obtain ⟨ha, hw⟩ := secant_unique hAB hWB hAW hB hl
        exact Prod.ext (Prod.ext ha hw) hij
    norm_num at ht
    have := hf_count a b
    change (linePoints V line[ℝ, a, b]).card ≤ _ at this
    omega
  have hVcard : V.card ≤ 7 * m + 3 := by
    have hcard := Finset.card_union_le B ((Finset.univ : Finset T).image f)
    have himg := Finset.card_image_le (s := (Finset.univ : Finset T)) (f := f)
    have hT : (Finset.univ : Finset T).card = 6 * m := by
      simp [T, I, Fintype.card_prod, hA, hWcard]
      omega
    change V.card ≤ _ at hcard
    omega
  let quad : I → Pt × Pt × Pt × Pt := fun i => (i.1, f (i, false), i.2, f (i, true))
  let Q : Finset (Pt × Pt × Pt × Pt) := Finset.univ.image quad
  have hquad_line (i : I) : line[ℝ, (i.1 : Pt), f (i, false)] = line[ℝ, (i.1 : Pt), (i.2 : Pt)] := by
    exact affineSpan_pair_eq_of_mem_of_mem_of_ne (left_mem_affineSpan_pair _ _ _)
      (fon (i, false)).2 (fun heq => (fon (i, false)).1 (heq ▸ hAB i.1.property))
  have hquad4 (i : I) : line[ℝ, (i.1 : Pt), (i.2 : Pt)] ∈
      EuclideanGeometry.linesWithPointsFor 4 (V : Set Pt) := by
    let L := line[ℝ, (i.1 : Pt), (i.2 : Pt)]
    change (∃ a ∈ (V : Set Pt), ∃ b ∈ (V : Set Pt), ∃ _ : a ≠ b, line[ℝ, a, b] = L) ∧
      ((L : Set Pt) ∩ (V : Set Pt)).ncard = 4
    refine ⟨⟨i.1, hBV (hAB i.1.property), i.2, hBV (hWB i.2.property), huv i, rfl⟩, ?_⟩
    rw [linePoints_ncard]
    apply Nat.le_antisymm (hVcap _ _)
    let S : Finset Pt := {(i.1 : Pt), (i.2 : Pt), f (i, false), f (i, true)}
    have hSf : S.card = 4 := by
      have hn (t : Bool) : f (i, t) ≠ (i.1 : Pt) :=
        fun e => (fon (i, t)).1 (e ▸ hAB i.1.property)
      have hw (t : Bool) : f (i, t) ≠ (i.2 : Pt) :=
        fun e => (fon (i, t)).1 (e ▸ hWB i.2.property)
      have hft : f (i, false) ≠ f (i, true) := by
        intro e
        cases congrArg Prod.snd (finj e)
      simp [S, huv i, (hn false).symm, (hn true).symm, (hw false).symm, (hw true).symm, hft]
    have hSub : S ⊆ linePoints V L := by
      intro x hx
      simp only [S, Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact mem_linePoints.mpr ⟨hBV (hAB i.1.property), left_mem_affineSpan_pair _ _ _⟩
      · exact mem_linePoints.mpr ⟨hBV (hWB i.2.property), right_mem_affineSpan_pair _ _ _⟩
      · exact mem_linePoints.mpr ⟨hfV (i, false), (fon (i, false)).2⟩
      · exact mem_linePoints.mpr ⟨hfV (i, true), (fon (i, true)).2⟩
    exact hSf ▸ Finset.card_le_card hSub
  have hdata : ∀ q ∈ Q, q.1 ∈ A ∧ q.2.1 ∈ V1 ∧ q.2.2.1 ∈ W ∧ q.2.2.2 ∈ V3 ∧
      line[ℝ, q.1, q.2.1] ∈ EuclideanGeometry.linesWithPointsFor 4 (V : Set Pt) ∧
      q.2.2.1 ∈ line[ℝ, q.1, q.2.1] ∧ q.2.2.2 ∈ line[ℝ, q.1, q.2.1] := by
    intro q hq
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hq
    change (i.1 : Pt) ∈ A ∧ f (i, false) ∈ V1 ∧ (i.2 : Pt) ∈ W ∧ f (i, true) ∈ V3 ∧ _
    refine ⟨i.1.property, Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩,
      i.2.property, Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩, ?_⟩
    simp only [quad, hquad_line]
    exact ⟨hquad4 i, right_mem_affineSpan_pair _ _ _, (fon (i, true)).2⟩
  have hunique : ∀ q ∈ Q, ∀ r ∈ Q,
      (q.1 = r.1 ∧ q.2.1 = r.2.1) ∨ (q.1 = r.1 ∧ q.2.2.1 = r.2.2.1) ∨
        (q.1 = r.1 ∧ q.2.2.2 = r.2.2.2) ∨ (q.2.1 = r.2.1 ∧ q.2.2.1 = r.2.2.1) ∨
        (q.2.1 = r.2.1 ∧ q.2.2.2 = r.2.2.2) ∨ (q.2.2.1 = r.2.2.1 ∧ q.2.2.2 = r.2.2.2) → q = r := by
    intro q hq r hr hqr
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hq
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hr
    apply congrArg quad
    have heq1 (hf : f (i, false) = f (j, false)) : i = j := congrArg Prod.fst (finj hf)
    have heq3 (hf : f (i, true) = f (j, true)) : i = j := congrArg Prod.fst (finj hf)
    rcases hqr with ⟨_, h1⟩ | ⟨ha, hw⟩ | ⟨_, h3⟩ | ⟨h1, _⟩ | ⟨h1, _⟩ | ⟨_, h3⟩
    · exact heq1 h1
    · exact Prod.ext (Subtype.ext ha) (Subtype.ext hw)
    · exact heq3 h3
    · exact heq1 h1
    · exact heq1 h1
    · exact heq3 h3
  have hthrough {a : Pt} (ha : a ∈ A) {w : Pt} (hw : w ∈ W) :
      ∃ q ∈ Q, q.1 = a ∧ q.2.2.1 = w := by
    let i : I := (⟨a, ha⟩, ⟨w, hw⟩)
    exact ⟨quad i, Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩, rfl, rfl⟩
  have hWV : W ⊆ V := hWB.trans hBV
  refine ⟨⟨V, A, V1, W, V3, nonCollinear_of_lineCap hVcap,
    hAB.trans hBV, hV1V, hWV, hV3V, hDis1.mono_left hAB, hAW, hDis3.mono_left hAB,
    hDis1.symm.mono_right hWB, hDis13, hDis3.mono_left hWB, hA0, hAx, hAy, Q, hdata, hunique, ?_⟩,
    hWcard, ?_, hVcard⟩
  · intro w hw
    exact ⟨(hW w hw).1, (hW w hw).2.1, (hW w hw).2.2,
      hthrough hA0 hw, hthrough hAx hw, hthrough hAy hw⟩
  · rw [← hWcard]
    exact Finset.card_le_card hWV

end Erdos101ThreeFoci


theorem OMA.disproof : ¬ (OMA.R_Erdos101_erdos_101_R4_H2_R1_H2_R1.H2) := by
  classical
  intro h
  obtain ⟨N, hN⟩ := h (1 / 8) (by norm_num)
  let m := max N 3
  obtain ⟨S, hW, hVlo, hVhi⟩ := Erdos101ThreeFoci.exists_configuration
    (fun P _ _ hab => OMA.Erdos101Geometry.fresh_on_line P hab)
    OMA.Erdos101Geometry.anchors OMA.Erdos101Geometry.anchors_card
    OMA.Erdos101Geometry.zero_mem_anchors OMA.Erdos101Geometry.anchorX_mem_anchors
    OMA.Erdos101Geometry.anchorY_mem_anchors OMA.Erdos101Geometry.exists_three_foci_base m
  have hbound := hN S.V S.V0 S.V1 S.V2 S.V3 ((Nat.le_max_left _ _).trans hVlo)
    S.noFive S.V0_sub S.V1_sub S.V2_sub S.V3_sub S.dis01 S.dis02 S.dis03 S.dis12 S.dis13 S.dis23
    S.zero_mem S.x_mem S.y_mem S.Q S.incidence S.pairUnique S.V2 (fun _ hw => hw) S.throughAnchors
  rw [hW] at hbound
  have hVcast : (S.V.card : ℝ) ≤ 7 * m + 3 := by exact_mod_cast hVhi
  have hm : 3 ≤ (m : ℝ) := by exact_mod_cast (Nat.le_max_right N 3)
  linarith
