import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Trace

open Matrix
open scoped BigOperators ComplexOrder

/-- The trace of the matrix exponential. -/
noncomputable def brietHarremoesTraceExp {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : ℂ :=
  Matrix.trace (NormedSpace.exp A)

/-- A density matrix is positive semidefinite with trace one. -/
def brietHarremoesIsDensity {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Briët and Harremoës, §VI, with exponential convexity as in Definition 4. -/
def wishpool_target_prop : Prop :=
  ∀ (n N : ℕ) (ρ : Fin N → Matrix (Fin n) (Fin n) ℂ) (c : Fin N → ℝ),
    (∀ i, brietHarremoesIsDensity (ρ i)) →
    0 ≤ (∑ i, ∑ j, ((c i * c j : ℝ) : ℂ) *
      brietHarremoesTraceExp ((1 / 2 : ℂ) • (ρ i + ρ j))).re
