import SmoothGrouping

open EntropyGrouping

namespace SmoothGroupingClaim

theorem optimum (B : ℕ) (ρ ε : ℝ) (hB : 0 < B) (hr : 0 < ρ) (he : 0 ≤ ε) (he1 : ε < 1) :
    IsLeast {c : ℝ | EntropyWorks B ρ ε c} (constantOf (1+ρ) (factor B (1+ρ))) := by
  exact entropy_least hB hr he he1

theorem criterion86 (B : ℕ) (ρ ε : ℝ) (hB : 0 < B) (hr : 0 < ρ) (he : 0 ≤ ε) (he1 : ε < 1) :
    Equation86 B ρ ε ↔ 1 ≤ (B:ℝ)^(-(ρ/(1+ρ))) + (2:ℝ)^(-(ρ/(1+ρ))) := by
  exact equation_86_iff hB hr he he1

end SmoothGroupingClaim
