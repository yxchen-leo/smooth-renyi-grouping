import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.MeanInequalitiesPow
import Mathlib.Basic.Real.ConjExponents
import Mathlib.Data.Prod.Lex
import Mathlib.Algebra.BigOperators.Fin

/-! The problem in the log and infimum normalization, with no proof imports. -/
open Finset
noncomputable section
namespace EntropyGrouping
variable {ι : Type*} [Fintype ι] {n B : ℕ}

def factor (B : ℕ) (d : ℝ) : ℝ := ((B:ℝ) ^ (1/d)) / B

def constantOf (d k : ℝ) : ℝ :=
  (k / (1 - (1-k) ^ (Real.conjExponent d)) ^ (1/Real.conjExponent d)) ^ d

abbrev Cell (n B : ℕ) := Fin n ×ₗ Fin B

def rows (p : Cell n B → ℝ) (i : Fin n) : ℝ := ∑ j : Fin B, p (toLex (i,j))

/-- Unnormalized power sum in the definition of smooth Rényi entropy, before
taking the logarithm. Each retained coordinate is bounded by its original mass. -/
def sumsAt (α ε : ℝ) (p : ι → ℝ) : Set ℝ :=
  {v | ∃ q : ι → ℝ, (∀ i, 0 ≤ q i ∧ q i ≤ p i) ∧
    1-ε ≤ (∑ i, q i) ∧ v = ∑ i, (q i)^α}

/-- Base-two logarithms, finite alphabet, no renormalization. -/
def smoothedEntropy (α ε : ℝ) (p : ι → ℝ) : ℝ :=
  (1-α)⁻¹ * Real.logb 2 (sInf (sumsAt α ε p))

/-- The original right side written with the same logarithm as in (86). -/
def Equation86 (B : ℕ) (ρ ε : ℝ) : Prop :=
  ∀ n : ℕ, 0 < n → ∀ p : Cell n B → ℝ, (∀ x, 0 ≤ p x) → Antitone p → (∑ x, p x) = 1 →
  (2:ℝ)^(ρ * smoothedEntropy (1/(1+ρ)) ε (rows p)) ≤
     1-ε + (2:ℝ)^ρ * (2:ℝ)^(ρ * smoothedEntropy (1/(1+ρ)) ε p - ρ * Real.logb 2 B)

/-- Replace the coefficient in the proposed inequality by a real number c. -/
def EntropyWorks (B : ℕ) (ρ ε c : ℝ) : Prop :=
  ∀ n : ℕ, 0 < n → ∀ p : Cell n B → ℝ, (∀ x, 0 ≤ p x) → Antitone p → (∑ x, p x) = 1 →
    (2:ℝ)^(ρ * smoothedEntropy (1/(1+ρ)) ε (rows p)) ≤
      1-ε + c * (2:ℝ)^(ρ * smoothedEntropy (1/(1+ρ)) ε p)

end EntropyGrouping
end
