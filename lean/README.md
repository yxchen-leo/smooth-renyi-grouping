# Lean proofs of the grouping inequality

Import [Solution](Solution.lean) for all 26 comparison targets, including the original nine in `SmoothGroupingClaim`. The 17 newer results belong to `EntropyGrouping` or its subnamespaces. To read the hypotheses without importing the proofs, open [Challenge](Challenge.lean) separately. Its 26 placeholders belong to the specification only. Do not import both environments together.

- [GroupingSpec](GroupingSpec.lean) defines the entropy problem and the example. [Grouping](Grouping.lean) proves the violation.
- [GroupingBound](GroupingBound.lean), [GroupingSharp](GroupingSharp.lean) and [GroupingFixed](GroupingFixed.lean) pass from an array estimate to sharpness at a prescribed error level. [GroupingSmooth](GroupingSmooth.lean) proves optimality of prefix truncation.
- [GroupingEntropy](GroupingEntropy.lean), [GroupingOptimal](GroupingOptimal.lean) and [GroupingStrict](GroupingStrict.lean) return to logarithms and exclude equality for finite inputs.
- [GroupingPeak](GroupingPeak.lean), [GroupingLoss](GroupingLoss.lean), [GroupingFacts](GroupingFacts.lean), [GroupingArrays](GroupingArrays.lean) and [GroupingRaw](GroupingRaw.lean) treat the scalar maximum and all sequences approaching it.
- [GroupingGain](GroupingGain.lean) proves (3.3). [GroupingRho](GroupingRho.lean) contains the unit-rho threshold and the size test in Example 3.2.
- [GroupingJointSpec](GroupingJointSpec.lean) and [GroupingJoint](GroupingJoint.lean) handle side information under a single global smoothing constraint.
- [LossTerms](LossTerms.lean) proves (2.3) and (2.4) and the positivity in (3.1). [Singleton](Singleton.lean) gives the exact singleton-block result at zero error. [Illustration](Illustration.lean) checks both rows of Example 3.2.
- [CapDomain](CapDomain.lean) defines the finite problem and proves attainment. The proof of (3.2) starts in [CapLaw](CapLaw.lean). It uses [CapLimits](CapLimits.lean) for the lower bound and [CapFit](CapFit.lean) for the matching construction. [CapRates](CapRates.lean) gives the leading power and coefficient. See the [proof index](../docs/lean-index.md) for the remaining steps.

From this directory, run `lake exe cache get` and `lake build` for the proof and audit modules. From the repository root run `python scripts/check_lean.py` to rebuild both interfaces separately, check all 183 declarations, compare and replay. The [module inventory](audit.json) gives the import graph. The [comparison configuration](comparator.json) lists the 26 targets.

[Theorem map](../docs/theorem-map.md) · [Reproduction instructions](../docs/reproducibility.md)
