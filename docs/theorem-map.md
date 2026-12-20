# Paper and Lean correspondence

[Paper](../output/pdf/SmoothGrouping.pdf) · [Independent statements](../lean/Challenge.lean) · [Proofs](../lean/Solution.lean) · [Axiom audit](../lean/Audit.lean) · [Verification](../verification/README.md)

## Which question is answered?

[Saito and Joudeh, Proposition 3](https://arxiv.org/pdf/2510.09015v1#page=10) proves (86) for blocks of two. Their [conclusion](https://arxiv.org/pdf/2510.09015v1#page=17) raises the extension to other group sizes. Our (1.3) is that proposed inequality. Take $B$ to be the integer part of $2^D$ for a nonnegative distortion threshold $D$. Every positive integer $B$ arises by taking $D$ equal to the base-two logarithm of $B$. The right side uses the actual block size. The formal predicate `Equation86` keeps the logarithm and the infimum over all subprobabilities of mass at least $1-\varepsilon$. Theorem 1.1 determines the full range of this extension. Example 1.2 uses three-symbol groups and zero error.

[GroupingSpec](../lean/GroupingSpec.lean) uses `Antitone` on the lexicographic index for a block and a position in the block. This allows ties. The number of blocks is positive. Padding a partial block with zeros leaves the two optimization problems unchanged. Feasible mass at a new position is forced to zero, and dropping those positions recovers the original competitors. The paper explains this identification. The Lean input is the padded vector.

## Nine comparisons

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Theorem 1.1, least constant in (1.5) at every fixed smoothing level | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.optimum` |
| Theorem 1.1, equivalence of (1.3) for every source and (1.6) | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.criterion86` |
| Theorem 1.1, strict inequality for every finite source at the least constant | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.nonattainment` |
| After Theorem 1.1, (1.3) at rho = 1 holds for all sources exactly for B at most 11 | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.thresholdOne` |
| Example 1.2, the decreasing four-letter law, grouping and violation with ordinary Rényi entropy | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.fourLetters` |
| Proposition 2.2 for ordered retained arrays of positive mass | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.extremizing` |
| The lower bound (3.3) in the proof of Theorem 3.1 | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.finiteTail` |
| Example 3.2, the exact capacity test for the discarded tail at error 1/4 | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.exampleFit` |
| Corollary 4.1, optimal coefficient for the power functional with one joint budget | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.conditional` |

## How much of the argument is formal?

| Paper | What can be checked |
| --- | --- |
| (1.1)–(1.6), Theorem 1.1 | Definitions, power conversion, least coefficient, strictness and the proposed range are formal. The form of (1.4) uses the conjugate exponent in Lean. The monotonicity discussion and simplified expression for the coefficient at unit rho are prose calculations. The integer threshold has a separate proof. |
| Example 1.2 | The size identity, probabilities and violation are proved. At zero error the only allowed retained vector is the source. The example uses the ordinary entropy directly. The integer calculation is repeated in [Python](../computations/check.py). |
| (2.1)–(2.3), Lemma 2.1 | The truncation, commutation, ratio identity, comparison of consecutive blocks and summed upper bound are proved. Lean takes a finite sum of inequalities. The displayed sum of individual slacks is the paper's rearrangement. |
| Proposition 2.2 and (2.4) | The convergence equivalence is formal for all decreasing retained arrays of positive mass. Pad to at least two blocks and continue by zeros. This also locates the second coordinate when $B=1$. Apply the truncation and ratio identities to the source in the paper. Lean uses compactness of seven statistics. The three-term loss identity is part of the written argument. |
| Theorem 3.1 | The terminal gain of (3.1) and estimate (3.3) occur in the proof modules. The positivity argument for the residual coefficient, matching constructions including (3.4), optimization over alphabet size and asymptotic expansion (3.2) remain paper arguments. |
| Example 3.2 and the final remark | Lean proves the capacity equivalence at error one quarter. Python evaluates the displayed family. The finite-size formula at $B=1$ and zero error follows by convexity in the text. |
| Corollary 4.1 | `JointWorks` uses the power form with one retained-mass constraint across all rows. The infimum and the proof allow different orderings for different side information values. There is no separate conditional logarithm comparison. |

These comparisons concern mathematical statements. Authorship, historical references, novelty and the interpretation of the source question require reading the sources.

## Supporting declarations

The remaining 73 names have individual axiom reports and are included in the kernel replay. The independent parameter and definition comparisons above concern the nine public statements.

| Statement or proof step | Lean module | Declaration |
| --- | --- | --- |
| Example 1.2, positivity, total mass, order and the two block probabilities | [Grouping](../lean/Grouping.lean) | `EntropyGrouping.law` |
| Example 1.2, taking D to be the base-two logarithm of 3 gives B = 3 | [Grouping](../lean/Grouping.lean) | `EntropyGrouping.group_size` |
| Example 1.2, strict violation at rho = 5 | [Grouping](../lean/Grouping.lean) | `EntropyGrouping.violates_86` |
| The seven statistics of a normalized array belong to the compact feasible set | [GroupingArrays](../lean/GroupingArrays.lean) | `EntropyGrouping.stats_mem` |
| Proposition 2.2 for arrays already normalized to sum one | [GroupingArrays](../lean/GroupingArrays.lean) | `EntropyGrouping.extremizing_iff` |
| The factor k is positive and at most one | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.factor_bounds` |
| Nonnegativity of the block norm | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.norm_nonneg` |
| Upper bound by the sum of the nonnegative entries in a block | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.norm_sum_le` |
| Norm of a constant block | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.norm_const` |
| Estimate comparing consecutive blocks across a separating level | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.two_blocks` |
| Scalar envelope bound in homogeneous form | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.scalar_bound` |
| Linear estimate for the sum of block norms | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.grouped_norm_linear` |
| Block estimate with a first-block correction | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.grouped_norm_first` |
| Homogeneous block bound in the power coordinates | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.grouped_norm_bound` |
| Power bound retaining the first-block mass | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.grouped_first` |
| Homogeneous inequality for unnormalized retained arrays | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.grouped_bound` |
| Identity (1.2) in the log and power conventions | [GroupingEntropy](../lean/GroupingEntropy.lean) | `EntropyGrouping.exponentiate_entropy` |
| Convert (1.3) to its fixed-budget power formulation | [GroupingEntropy](../lean/GroupingEntropy.lean) | `EntropyGrouping.equation_iff_smooth` |
| Parameter criterion for equation (86) | [GroupingEntropy](../lean/GroupingEntropy.lean) | `EntropyGrouping.equation_86_iff` |
| Power of a nonnegative block norm | [GroupingFacts](../lean/GroupingFacts.lean) | `EntropyGrouping.norm_power` |
| Each entry is bounded by its block norm | [GroupingFacts](../lean/GroupingFacts.lean) | `EntropyGrouping.entry_le_norm` |
| Lower bound k times block mass for the block norm | [GroupingFacts](../lean/GroupingFacts.lean) | `EntropyGrouping.mass_le_norm` |
| A separating level follows from block order | [GroupingFacts](../lean/GroupingFacts.lean) | `EntropyGrouping.order_separates` |
| Order is preserved on passing to the remaining blocks | [GroupingFacts](../lean/GroupingFacts.lean) | `EntropyGrouping.order_drop` |
| Bounds for the second coordinate and the remaining entries | [GroupingFacts](../lean/GroupingFacts.lean) | `EntropyGrouping.order_second` |
| Estimate a power by a linear multiple on a bounded interval | [GroupingFacts](../lean/GroupingFacts.lean) | `EntropyGrouping.power_upper` |
| A bound at fixed smoothing transfers to homogeneous arrays | [GroupingFixed](../lean/GroupingFixed.lean) | `EntropyGrouping.smooth_implies_arrays` |
| Equivalence of fixed-budget and homogeneous bounds | [GroupingFixed](../lean/GroupingFixed.lean) | `EntropyGrouping.smooth_iff_arrays` |
| Least coefficient for the smoothed power expression | [GroupingFixed](../lean/GroupingFixed.lean) | `EntropyGrouping.smooth_least_coefficient` |
| Criterion for the proposed coefficient in the power formulation | [GroupingFixed](../lean/GroupingFixed.lean) | `EntropyGrouping.smooth_criterion` |
| Nonnegativity of the terminal-block gain in (3.1) | [GroupingGain](../lean/GroupingGain.lean) | `EntropyGrouping.endGain_nonneg` |
| Control one ordered block by the maximum terminal gain | [GroupingGain](../lean/GroupingGain.lean) | `EntropyGrouping.gain_block` |
| Accumulate the terminal gain bound over a tail | [GroupingGain](../lean/GroupingGain.lean) | `EntropyGrouping.gain_rows` |
| Inequality (3.3) for a normalized ordered array | [GroupingGain](../lean/GroupingGain.lean) | `EntropyGrouping.finite_tail` |
| Joint objective is bounded below | [GroupingJoint](../lean/GroupingJoint.lean) | `EntropyGrouping.joint_bddBelow` |
| One value of the side information recovers ordinary smoothing | [GroupingJoint](../lean/GroupingJoint.lean) | `EntropyGrouping.joint_single` |
| Rowwise comparison starting from a feasible joint competitor | [GroupingJoint](../lean/GroupingJoint.lean) | `EntropyGrouping.joint_compare` |
| Corollary 4.1, upper bound for the joint infimum | [GroupingJoint](../lean/GroupingJoint.lean) | `EntropyGrouping.joint_upper` |
| Corollary 4.1, sharpness by constant side information | [GroupingJoint](../lean/GroupingJoint.lean) | `EntropyGrouping.joint_least` |
| Compactness of the set of feasible statistics | [GroupingLoss](../lean/GroupingLoss.lean) | `EntropyGrouping.compact_stats` |
| Equality condition for the statistics | [GroupingLoss](../lean/GroupingLoss.lean) | `EntropyGrouping.stats_eq_iff` |
| Convergence criterion for sequences in the compact set | [GroupingLoss](../lean/GroupingLoss.lean) | `EntropyGrouping.stats_limit_iff` |
| Logarithmic and power statements are equivalent for every coefficient | [GroupingOptimal](../lean/GroupingOptimal.lean) | `EntropyGrouping.entropy_iff_smooth` |
| Least coefficient in the logarithmic formulation | [GroupingOptimal](../lean/GroupingOptimal.lean) | `EntropyGrouping.entropy_least` |
| Candidate maximizer belongs to the interval and achieves the scalar bound | [GroupingPeak](../lean/GroupingPeak.lean) | `EntropyGrouping.bestFirst_spec` |
| Uniqueness of the nonnegative maximizer | [GroupingPeak](../lean/GroupingPeak.lean) | `EntropyGrouping.scalar_unique` |
| Positivity of the normalizing factor | [GroupingRaw](../lean/GroupingRaw.lean) | `EntropyGrouping.rootMass_pos` |
| Positive-mass retained arrays yield normalized ordered coordinates | [GroupingRaw](../lean/GroupingRaw.lean) | `EntropyGrouping.normalized_order` |
| Rewrite the retained ratio in normalized coordinates | [GroupingRaw](../lean/GroupingRaw.lean) | `EntropyGrouping.ratio_eq` |
| Proposition 2.2, both directions for arbitrary positive retained masses | [GroupingRaw](../lean/GroupingRaw.lean) | `EntropyGrouping.retained_extremizing_iff` |
| Integer threshold for rho = 1 | [GroupingRho](../lean/GroupingRho.lean) | `EntropyGrouping.threshold_one` |
| Example 3.2, equivalent quadratic test | [GroupingRho](../lean/GroupingRho.lean) | `EntropyGrouping.fits_example` |
| The coefficient from (1.4) works for all homogeneous arrays | [GroupingSharp](../lean/GroupingSharp.lean) | `EntropyGrouping.works_upper` |
| Necessary scalar inequality from a head with an increasing number of tail entries | [GroupingSharp](../lean/GroupingSharp.lean) | `EntropyGrouping.necessary` |
| Sharpness of the homogeneous bound | [GroupingSharp](../lean/GroupingSharp.lean) | `EntropyGrouping.least_coefficient` |
| Characterization of all admissible homogeneous coefficients | [GroupingSharp](../lean/GroupingSharp.lean) | `EntropyGrouping.works_iff` |
| Criterion for the homogeneous version of (1.3) | [GroupingSharp](../lean/GroupingSharp.lean) | `EntropyGrouping.criterion` |
| Pointwise capacity constraints on the retained vector | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.retain_bounds` |
| Truncation preserves decreasing order | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.retain_antitone` |
| Power-sum minimization by the prefix truncation in (2.1) | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.retain_minimizes` |
| Total mass of the retained vector | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.sum_retain` |
| Attainment of the smooth power objective | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.smooth_isLeast` |
| Taking consecutive block sums preserves decreasing order | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.rows_antitone` |
| Summing block totals preserves total mass | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.sum_cells` |
| Lexicographic prefix decomposition at a cell | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.before_cell` |
| Truncation commutes with taking block sums | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.retain_rows` |
| First-block estimate in finite lexicographic coordinates | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.cells_first` |
| Power estimate for a smoothed ordered subprobability | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.grouped_smooth` |
| Specialization to probability vectors at error epsilon | [GroupingSmooth](../lean/GroupingSmooth.lean) | `EntropyGrouping.probability_bound` |
| Positivity of the optimal coefficient | [GroupingStrict](../lean/GroupingStrict.lean) | `EntropyGrouping.constant_pos` |
| Strict inequality for finite retained arrays of positive mass | [GroupingStrict](../lean/GroupingStrict.lean) | `EntropyGrouping.cells_strict` |
| Strict inequality for the smoothed power expression | [GroupingStrict](../lean/GroupingStrict.lean) | `EntropyGrouping.smooth_strict` |
| Strictness in the entropy convention | [GroupingStrict](../lean/GroupingStrict.lean) | `EntropyGrouping.entropy_strict` |
