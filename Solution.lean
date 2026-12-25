module

/-
Definitions copied from Formal Conjectures, copyright 2025 The Formal Conjectures Authors,
licensed under Apache-2.0; see licenses/Apache-2.0.txt.
-/
public import Erdos1085

@[expose] public section

open Real
open scoped EuclideanGeometry Topology Finset
namespace PalomarErdos1085

open Classical in
/-- Number of unordered pairs at distance exactly one. -/
noncomputable def unitDistNum {X : Type*} [MetricSpace X] (s : Finset X) : ℕ :=
  #{p ∈ s.sym2 | dist p.out.1 p.out.2 = 1}

/-- Maximum number of unit distances among n distinct points in real dimension d. -/
noncomputable def f (d n : ℕ) : ℕ :=
  ⨆ (s : Finset (EuclideanSpace ℝ (Fin d))) (_ : s.card = n), unitDistNum s

/-- Theorem 1 (value): for d ≥ 3 and 2d ≤ n ≤ (5d−3)/2 the maximum is C(n,2)−4n+7d.
The equality is written without truncated natural subtraction. -/
theorem finite_band (d n : ℕ) (hd : 3 ≤ d) (h1 : 2 * d ≤ n) (h2 : 2 * n + 3 ≤ 5 * d) :
    f d n + 4 * n = n.choose 2 + 7 * d := by
  exact Erdos1085.erdos_1085_band d n hd h1 h2

/-- Theorem 1 (sphere): every extremal set in the narrower band 2n ≤ 5d−4 is spherical,
with radius 1/√2. -/
theorem finite_band_sphere (d n : ℕ) (hd : 3 ≤ d) (h1 : 2 * d ≤ n)
    (h2 : 2 * n + 4 ≤ 5 * d) (s : Finset (EuclideanSpace ℝ (Fin d))) (hs : s.card = n)
    (hext : unitDistNum s = f d n) :
    ∃ c : EuclideanSpace ℝ (Fin d), (s : Set (EuclideanSpace ℝ (Fin d))) ⊆
      Metric.sphere c (1 / √2) := by
  exact Erdos1085.erdos_1085_sphere d n hd h1 h2 s hs hext

end PalomarErdos1085
