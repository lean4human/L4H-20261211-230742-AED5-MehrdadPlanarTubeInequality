import Mathlib

open scoped BigOperators Pointwise

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    let embed (p : ℤ × ℤ) : ℝ × ℝ := (p.1, p.2)
    let length (p : ℤ × ℤ) : ℕ := max p.1.natAbs p.2.natAbs
    let directions : Finset (ℤ × ℤ) :=
      ((Finset.Icc (0 : ℤ) (n : ℤ)) ×ˢ Finset.Icc (-(n : ℤ)) (n : ℤ)).filter
        fun d => (0 < d.1 ∨ 0 < d.2) ∧ d.1.natAbs.Coprime d.2.natAbs
    let H : Set (ℝ × ℝ) :=
      ∑ d ∈ directions, segment ℝ 0 (embed ((n / length d) • d))
    let ball (z : ℤ × ℤ) : Set (ℤ × ℤ) := {p | length (p - z) ≤ n}
    let available (P : Set (ℝ × ℝ)) (z : ℤ × ℤ) : Set (ℤ × ℤ) :=
      {p | p ∈ ball z ∧ embed p ∈ P}
    let boundary (P : Set (ℝ × ℝ)) : Set (ℤ × ℤ) :=
      {z | embed z ∈ frontier P}
    let isVertex (P : Set (ℝ × ℝ)) (v : ℤ × ℤ) : Prop :=
      embed v ∈ P ∧
        ∀ x ∈ P, ∀ y ∈ P, ∀ t : ℝ, 0 < t → t < 1 →
          embed v = (1 - t) • x + t • y → x = y
    let forcedCenters (P : Set (ℝ × ℝ)) : Set (ℤ × ℤ) :=
      {z | z ∈ boundary P ∧ ∃ v : ℤ × ℤ, isVertex P v ∧ z ∈ available P v}
    let unionOfBalls (P : Set (ℝ × ℝ)) (centers : Set (ℤ × ℤ)) : Set (ℤ × ℤ) :=
      {p | ∃ z ∈ centers, p ∈ available P z}
    let majority : ℤ := 2 * (n : ℤ) * (n : ℤ) + 2 * (n : ℤ) + 1
    let slack (P : Set (ℝ × ℝ)) (z : ℤ × ℤ) : ℤ :=
      ((available P z).ncard : ℤ) - majority
    let lowerBound (P : Set (ℝ × ℝ)) : ℤ :=
      let centers := forcedCenters P
      ((unionOfBalls P centers).ncard : ℤ) - (∑ᶠ z : ↥centers, slack P z.1)
    let baseCount : ℤ := ((unionOfBalls H (boundary H)).ncard : ℤ)
    ∀ vertices : Finset (ℤ × ℤ), 2 ≤ vertices.card →
      let Q : Set (ℝ × ℝ) := convexHull ℝ {p | ∃ v ∈ vertices, embed v = p}
      baseCount + 2 ≤ lowerBound (H + Q)
