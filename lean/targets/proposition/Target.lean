import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

open scoped BigOperators

/-- The squared Frobenius norm of a complex square matrix. -/
def QDeformedCommutator.frobeniusSq {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ∑ i, ∑ j, Complex.normSq (A i j)

/-- Conjecture 1 of arXiv:2202.11520v2, including sharpness in dimensions at least two. -/
def wishpool_target_prop : Prop :=
  (∀ (n : ℕ) (q : ℝ), 0 < q → ∀ A B : Matrix (Fin n) (Fin n) ℂ,
    (Matrix.trace A = 0 ∨ Matrix.trace B = 0) →
      QDeformedCommutator.frobeniusSq (A * B - (q : ℂ) • (B * A)) ≤
        (1 + q ^ 2) * QDeformedCommutator.frobeniusSq A * QDeformedCommutator.frobeniusSq B) ∧
  (∀ (n : ℕ), 2 ≤ n → ∀ (q : ℝ), 0 < q → ∃ A B : Matrix (Fin n) (Fin n) ℂ,
    A ≠ 0 ∧ B ≠ 0 ∧ (Matrix.trace A = 0 ∨ Matrix.trace B = 0) ∧
      QDeformedCommutator.frobeniusSq (A * B - (q : ℂ) • (B * A)) =
        (1 + q ^ 2) * QDeformedCommutator.frobeniusSq A * QDeformedCommutator.frobeniusSq B)
