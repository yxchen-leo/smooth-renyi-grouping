module

public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.Analysis.MeanInequalitiesPow
public import Mathlib.Basic.Real.ConjExponents
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Topology.Bases

@[expose] public section
/-! The problem in the log and infimum normalization, with no proof imports. -/
open Finset
noncomputable section
namespace EntropyGrouping
variable {ι : Type*} [Fintype ι] {n B : ℕ}

/-- Scaling of the block norm relative to the sum on a constant block of length B. -/
def factor (B : ℕ) (d : ℝ) : ℝ := ((B:ℝ) ^ (1/d)) / B

/-- Optimal coefficient in (1.4), expressed with the conjugate exponent of d. -/
def constantOf (d k : ℝ) : ℝ :=
  (k / (1 - (1-k) ^ (Real.conjExponent d)) ^ (1/Real.conjExponent d)) ^ d

/-- A block index followed by a position within the block, in lexicographic order. -/
abbrev Cell (n B : ℕ) := Fin n ×ₗ Fin B

/-- Grouped vector obtained by summing the entries of each block. -/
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

noncomputable section
namespace EntropyGrouping
open Finset
variable {B : ℕ}

/-- Attainable sums of the conditional power objectives with joint retained mass at least s. -/
def jointValues {ι : Type*} [Fintype ι] {m : ℕ}
    (d s : ℝ) (p : Fin m → ι → ℝ) : Set ℝ :=
  {v | ∃ q : Fin m → ι → ℝ, (∀ y i, 0 ≤ q y i ∧ q y i ≤ p y i) ∧
    s ≤ (∑ y, ∑ i, q y i) ∧ v = ∑ y, (∑ i, q y i ^ (1/d))^d}

/-- The power form of conditional smoothing. Each y has its own ordering,
while the rows share one global budget. -/
def JointWorks (B : ℕ) (d s c : ℝ) : Prop :=
  ∀ m n : ℕ, 0 < n → ∀ p : Fin m → Cell n B → ℝ,
    (∀ y x, 0 ≤ p y x) → (∀ y, Antitone (p y)) → (∑ y, ∑ x, p y x) = 1 →
    sInf (jointValues d s (fun y => rows (p y))) ≤ s + c * sInf (jointValues d s p)

/-- The four strictly positive source probabilities in Example 1.2, in decreasing order. -/
def P : Fin 4 → ℝ :=
  ![531441/531444, 1/531444, 1/531444, 1/531444]

/-- The masses of the two groups obtained by placing the first three letters together. -/
def Z (j : Fin 2) : ℝ :=
  ∑ i : Fin 4, if (i.val / 3 = j.val) then P i else 0

/-- Ordinary base-two Rényi entropy of order a, used at zero smoothing. -/
def renyi {n : ℕ} (a : ℝ) (p : Fin n → ℝ) : ℝ :=
  (1 - a)⁻¹ * Real.logb 2 (∑ i, (p i)^a)

/-- The ℓᵈ norm of a nonnegative block of B coordinates for d greater than one. -/
def blockNorm (d : ℝ) (f : Fin B → ℝ) : ℝ := (∑ i, (f i)^d) ^ (1/d)

/-- Nonnegative rows in decreasing order, with adjacent rows separated through index n. -/
def Ordered (n : ℕ) (u : ℕ → Fin B → ℝ) : Prop :=
  (∀ i j, 0 ≤ u i j) ∧ (∀ i, Antitone (u i)) ∧
    ∀ i < n, ∀ j l, u (i+1) l ≤ u i j

/-- Second entry of the flattened array, in the next row if the block size is one. -/
def second (hB : 0 < B) (u : ℕ → Fin B → ℝ) : ℝ :=
  if h : 1 < B then u 0 ⟨1,h⟩ else u 1 ⟨0,hB⟩

/-- The maximizer of the scalar envelope a ↦ (k+(1-k)a)^d − a^d on the unit interval. -/
def bestFirst (d k : ℝ) : ℝ :=
  (1-k)^((d-1)⁻¹) * (k / (1 - (1-k)^Real.conjExponent d))

/-- Sum of the d-th roots of the entries in the first n blocks. -/
def rootMass (d : ℝ) (n : ℕ) (q : ℕ → Fin B → ℝ) : ℝ :=
  ∑ i ∈ range n, ∑ j, q i j ^ (1/d)

/-- Take d-th roots and divide by their total mass in the first n blocks. -/
def normalize (d : ℝ) (n : ℕ) (q : ℕ → Fin B → ℝ) (i : ℕ) (j : Fin B) : ℝ :=
  q i j ^ (1/d) / rootMass d n q

/-- Grouped power minus retained mass, divided by the ungrouped power, over n blocks. -/
def retainedRatio (d : ℝ) (n : ℕ) (q : ℕ → Fin B → ℝ) : ℝ :=
  ((∑ i ∈ range n, (∑ j, q i j) ^ (1/d))^d - ∑ i ∈ range n, ∑ j, q i j) /
    rootMass d n q ^ d

/-- Maximum of the excess of the norm of a block of initial ones over k times its length. -/
def endGain (B : ℕ) (d : ℝ) : ℝ :=
  (range (B+1)).sup' (nonempty_range_iff.mpr (Nat.succ_ne_zero B))
    (fun l => (l:ℝ)^(1/d) - factor B d * l)

end EntropyGrouping
end

open EntropyGrouping Finset Filter Topology

/- Specification only. Placeholder proofs are deliberate. Never imported by Solution. -/
namespace SmoothGroupingClaim

theorem optimum (B : ℕ) (ρ ε : ℝ) (hB : 0 < B) (hr : 0 < ρ) (he : 0 ≤ ε) (he1 : ε < 1) :
    IsLeast {c : ℝ | EntropyWorks B ρ ε c} (constantOf (1+ρ) (factor B (1+ρ))) := by
  sorry

theorem criterion86 (B : ℕ) (ρ ε : ℝ) (hB : 0 < B) (hr : 0 < ρ) (he : 0 ≤ ε) (he1 : ε < 1) :
    Equation86 B ρ ε ↔ 1 ≤ (B:ℝ)^(-(ρ/(1+ρ))) + (2:ℝ)^(-(ρ/(1+ρ))) := by
  sorry

theorem nonattainment (B n : ℕ) (ρ ε : ℝ) (hB : 0 < B) (hr : 0 < ρ)
    (he : 0 ≤ ε) (he1 : ε < 1) (hn : 0 < n) (p : Cell n B → ℝ)
    (hp : ∀ x, 0 ≤ p x) (ho : Antitone p) (hm : ∑ x, p x = 1) :
    (2:ℝ)^(ρ * smoothedEntropy (1/(1+ρ)) ε (rows p)) <
      1-ε + constantOf (1+ρ) (factor B (1+ρ)) *
          (2:ℝ)^(ρ * smoothedEntropy (1/(1+ρ)) ε p) := by
  sorry

theorem thresholdOne (B : ℕ) (ε : ℝ) (hB : 0 < B) (he : 0 ≤ ε) (he1 : ε < 1) :
    Equation86 B 1 ε ↔ B ≤ 11 := by
  sorry

theorem fourLetters :
    (∀ i, 0 < P i) ∧ (∑ i, P i) = 1 ∧ Antitone P ∧
    Z 0 = 531443 / 531444 ∧ Z 1 = 1 / 531444 ∧
    1 - (0:ℝ) + 2 ^ (5:ℕ) * (2:ℝ) ^ (5 * renyi (1/(1+5)) P - 5 * Real.logb 2 3)
      < (2:ℝ) ^ (5 * renyi (1/(1+5)) Z) := by
  sorry

theorem extremizing (B : ℕ) (d : ℝ) (hB : 0 < B) (hd : 1 < d)
    (N : ℕ → ℕ) (q : ℕ → ℕ → Fin B → ℝ)
    (hq : ∀ i, Ordered (N i+2) (q i))
    (hs : ∀ i, 0 < ∑ j ∈ range (N i+2), ∑ l, q i j l) :
    Tendsto (fun i => retainedRatio d (N i+2) (q i)) atTop (𝓝 (constantOf d (factor B d))) ↔
    Tendsto (fun i => normalize d (N i+2) (q i) 0 ⟨0,hB⟩) atTop (𝓝 (bestFirst d (factor B d))) ∧
    Tendsto (fun i => second hB (normalize d (N i+2) (q i))) atTop (𝓝 0) := by
  sorry

theorem finiteTail (B n : ℕ) (d : ℝ) (hB : 0 < B) (hd : 1 < d)
    (u : ℕ → Fin B → ℝ) (hu : Ordered (n+1) u)
    (hm : (∑ i ∈ range (n+1), ∑ j, u i j) = 1)
    (m : ℝ) (hmin : ∃ j, u 0 j = m) :
    factor B d * ((∑ j, u 0 j) - blockNorm d (u 0)) - endGain B d * m ≤
      factor B d + (1-factor B d) * blockNorm d (u 0) -
        ∑ i ∈ range (n+1), blockNorm d (u i) := by
  sorry

theorem exampleFit (m N : ℕ) (hm : 0 < m) (hN : m+1 < N) :
    (1/4 : ℝ) / (N - (m + 1 : ℝ)) ≤ 3 / ((m:ℝ) * (m+4)) ↔
      (m+8)^2 ≤ 12*N + 52 := by
  sorry

theorem conditional (B : ℕ) (ρ ε : ℝ) (hB : 0 < B) (hr : 0 < ρ)
    (he : 0 ≤ ε) (he1 : ε < 1) :
    IsLeast {c : ℝ | JointWorks B (1+ρ) (1-ε) c} (constantOf (1+ρ) (factor B (1+ρ))) := by
  sorry

end SmoothGroupingClaim
