# Lean proofs of the grouping inequality

[Solution](Solution.lean) states the nine results in `SmoothGroupingClaim`. Import [SmoothGrouping](SmoothGrouping.lean) to use the underlying results in `EntropyGrouping`. To read the hypotheses without importing the proofs, open [Challenge](Challenge.lean) separately. Its nine placeholders belong to the specification only. Do not import both environments together.

- [GroupingSpec](GroupingSpec.lean) defines the entropy problem and the example. [Grouping](Grouping.lean) proves the violation.
- [GroupingBound](GroupingBound.lean), [GroupingSharp](GroupingSharp.lean) and [GroupingFixed](GroupingFixed.lean) pass from an array estimate to sharpness at a prescribed error level. [GroupingSmooth](GroupingSmooth.lean) proves optimality of prefix truncation.
- [GroupingEntropy](GroupingEntropy.lean), [GroupingOptimal](GroupingOptimal.lean) and [GroupingStrict](GroupingStrict.lean) return to logarithms and exclude equality for finite inputs.
- [GroupingPeak](GroupingPeak.lean), [GroupingLoss](GroupingLoss.lean), [GroupingFacts](GroupingFacts.lean), [GroupingArrays](GroupingArrays.lean) and [GroupingRaw](GroupingRaw.lean) treat the scalar maximum and all sequences approaching it.
- [GroupingGain](GroupingGain.lean) proves (3.3). [GroupingRho](GroupingRho.lean) contains the unit-rho threshold and the size test in Example 3.2. The asymptotic (3.2) has a paper proof.
- [GroupingJointSpec](GroupingJointSpec.lean) and [GroupingJoint](GroupingJoint.lean) handle side information under a single global smoothing constraint.

From this directory, run `lake exe cache get` and `lake build` for the proof and audit modules. From the repository root run `python scripts/check_lean.py` to rebuild both interfaces separately, check all 82 declarations, compare and replay. The [module inventory](audit.json) gives the import graph. The [comparison configuration](comparator.json) lists the nine targets.

[Theorem map](../docs/theorem-map.md) · [Reproduction instructions](../docs/reproducibility.md)
