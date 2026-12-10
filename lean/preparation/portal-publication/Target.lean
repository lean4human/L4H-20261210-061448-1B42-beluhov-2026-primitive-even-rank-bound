import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

def beluhovGaleRobinsonRecurrence
    (I : Set ℤ) (s : ℤ → ℂ) (n₁ n₂ n₃ : ℕ) (a₁ a₂ a₃ : ℂ) : Prop :=
  let n : ℤ := (n₁ : ℤ) + (n₂ : ℤ) + (n₃ : ℤ)
  ∀ k : ℤ, k ∈ I → k + n ∈ I →
    s k * s (k + n) =
      a₁ * s (k + (n₁ : ℤ)) * s (k + n - (n₁ : ℤ)) +
      a₂ * s (k + (n₂ : ℤ)) * s (k + n - (n₂ : ℤ)) +
      a₃ * s (k + (n₃ : ℤ)) * s (k + n - (n₃ : ℤ))

def beluhovDiamondRankAtMost (I : Set ℤ) (s : ℤ → ℂ) (r : ℕ) : Prop :=
  ∀ (diagonal antidiagonal : Fin (r + 1) → ℤ),
    Function.Injective diagonal →
    Function.Injective antidiagonal →
    (∀ i j, (2 : ℤ) ∣ antidiagonal j - diagonal i) →
    (∀ i j, (diagonal i + antidiagonal j) / 2 ∈ I ∧
      (antidiagonal j - diagonal i) / 2 ∈ I) →
    Matrix.det (Matrix.of fun i j =>
      s ((diagonal i + antidiagonal j) / 2) *
        s ((antidiagonal j - diagonal i) / 2)) = 0

def wishpool_target_prop : Prop :=
  ∀ (m n₁ n₂ n₃ : ℕ),
    0 < n₁ → 0 < n₂ → 0 < n₃ →
    Nat.gcd n₁ (Nat.gcd n₂ n₃) = 1 →
    n₁ + n₂ + n₃ = 2 * m + 2 →
    ∀ (I : Set ℤ) (s : ℤ → ℂ) (a₁ a₂ a₃ : ℂ),
      (∀ l r k : ℤ, l ∈ I → r ∈ I → l ≤ k → k ≤ r → k ∈ I) →
      (∀ j : ℕ, j < n₁ + n₂ + n₃ → (j : ℤ) ∈ I) →
      (∀ j ∈ I, s j ≠ 0) →
      beluhovGaleRobinsonRecurrence I s n₁ n₂ n₃ a₁ a₂ a₃ →
      beluhovDiamondRankAtMost I s (2 ^ m)
