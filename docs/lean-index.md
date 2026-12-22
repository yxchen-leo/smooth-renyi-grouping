# Public Lean declarations

[Theorem map](theorem-map.md) · [Audit](../lean/audit.json) · [Proof entry point](../lean/Solution.lean)

## Independently stated results

The 26 declarations in this table have separate specifications in [Challenge](../lean/Challenge.lean). Each link gives the source of the proof.

| Statement | Declaration and proof |
| --- | --- |
| Theorem 1.1, least constant in (1.5) at every fixed smoothing level | [`SmoothGroupingClaim.optimum`](../lean/Solution.lean#L12) |
| Theorem 1.1, equivalence of (1.3) for every source and (1.6) | [`SmoothGroupingClaim.criterion86`](../lean/Solution.lean#L16) |
| Theorem 1.1, strict inequality for every finite source at the least constant | [`SmoothGroupingClaim.nonattainment`](../lean/Solution.lean#L20) |
| After Theorem 1.1, (1.3) at rho = 1 holds for all sources exactly for B at most 11 | [`SmoothGroupingClaim.thresholdOne`](../lean/Solution.lean#L28) |
| Example 1.2, the decreasing four-letter law, grouping and violation with ordinary Rényi entropy | [`SmoothGroupingClaim.fourLetters`](../lean/Solution.lean#L32) |
| Proposition 2.2 for ordered retained arrays of positive mass | [`SmoothGroupingClaim.extremizing`](../lean/Solution.lean#L39) |
| The lower bound (3.3) in the proof of Theorem 3.1 | [`SmoothGroupingClaim.finiteTail`](../lean/Solution.lean#L48) |
| Example 3.2, the exact capacity test for the discarded tail at error 1/4 | [`SmoothGroupingClaim.exampleFit`](../lean/Solution.lean#L57) |
| Corollary 4.1, optimal coefficient for the power functional with one joint budget | [`SmoothGroupingClaim.conditional`](../lean/Solution.lean#L62) |
| Lemma 2.1 and equation (2.3), exact telescoping for every finite positive block count | [`EntropyGrouping.slack_decomposition`](../lean/LossTerms.lean#L49) |
| Proposition 2.2 and equation (2.4), the three nonnegative summands of the exact deficit | [`EntropyGrouping.loss_decomposition`](../lean/LossTerms.lean#L65) |
| Section 3, equation (3.1), strict positivity of both the last-block gain and the remaining coefficient for B greater than one | [`EntropyGrouping.endGain_strict`](../lean/LossTerms.lean#L107) |
| Section 3, exact maximum for block size one and zero error on at most N letters, including N equal to one | [`EntropyGrouping.singleton_max`](../lean/Singleton.lean#L62) |
| Example 3.2, coefficient, extremal mass, upper bound, terminal gain, residual coefficient and maximum | [`EntropyGrouping.FourLetterTable.example_constants`](../lean/Illustration.lean#L79) |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 100 | [`EntropyGrouping.FourLetterTable.zero_100`](../lean/Illustration.lean#L206) |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 10000 | [`EntropyGrouping.FourLetterTable.zero_10000`](../lean/Illustration.lean#L214) |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 1000000 | [`EntropyGrouping.FourLetterTable.zero_1000000`](../lean/Illustration.lean#L222) |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 100000000 | [`EntropyGrouping.FourLetterTable.zero_100000000`](../lean/Illustration.lean#L230) |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 100 | [`EntropyGrouping.FourLetterTable.quarter_100`](../lean/Illustration.lean#L238) |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 10000 | [`EntropyGrouping.FourLetterTable.quarter_10000`](../lean/Illustration.lean#L246) |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 1000000 | [`EntropyGrouping.FourLetterTable.quarter_1000000`](../lean/Illustration.lean#L254) |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 100000000 | [`EntropyGrouping.FourLetterTable.quarter_100000000`](../lean/Illustration.lean#L262) |
| Section 3 and Theorem 3.1, the maximum C_N is attained on the ordered probability simplex up to the alphabet cap | [`EntropyGrouping.FiniteCap.optimum_attained`](../lean/CapDomain.lean#L121) |
| Section 3 and Theorem 3.1, equation (3.2) for every B greater than one, every positive rho and every fixed error in [0,1) | [`EntropyGrouping.FiniteCap.finite_alphabet_asymptotic`](../lean/CapLaw.lean#L81) |
| Section 3 and Theorem 3.1, positive limiting coefficient for the two stated powers of N at zero and positive error | [`EntropyGrouping.FiniteCap.power_law`](../lean/CapRates.lean#L92) |
| Example 3.2, the leading loss divided by v_N tends to two for B equal to four and rho equal to one | [`EntropyGrouping.FiniteCap.four_letter_limit`](../lean/CapRates.lean#L111) |

## Supporting results

The other 157 declarations have axiom reports and kernel checks. The independent comparison covers the first table.

| Statement | Declaration and proof |
| --- | --- |
| Example 1.2, positivity, total mass, order and the two block probabilities | [`EntropyGrouping.law`](../lean/Grouping.lean#L33) |
| Example 1.2, taking D to be the base-two logarithm of 3 gives B = 3 | [`EntropyGrouping.group_size`](../lean/Grouping.lean#L44) |
| Example 1.2, strict violation at rho = 5 | [`EntropyGrouping.violates_86`](../lean/Grouping.lean#L95) |
| The seven statistics of a normalized array belong to the compact feasible set | [`EntropyGrouping.stats_mem`](../lean/GroupingArrays.lean#L19) |
| Proposition 2.2 for arrays already normalized to sum one | [`EntropyGrouping.extremizing_iff`](../lean/GroupingArrays.lean#L123) |
| The factor k is positive and at most one | [`EntropyGrouping.factor_bounds`](../lean/GroupingBound.lean#L29) |
| Nonnegativity of the block norm | [`EntropyGrouping.norm_nonneg`](../lean/GroupingBound.lean#L39) |
| Upper bound by the sum of the nonnegative entries in a block | [`EntropyGrouping.norm_sum_le`](../lean/GroupingBound.lean#L43) |
| Norm of a constant block | [`EntropyGrouping.norm_const`](../lean/GroupingBound.lean#L59) |
| Estimate comparing consecutive blocks across a separating level | [`EntropyGrouping.two_blocks`](../lean/GroupingBound.lean#L67) |
| Scalar envelope bound in homogeneous form | [`EntropyGrouping.scalar_bound`](../lean/GroupingBound.lean#L94) |
| Linear estimate for the sum of block norms | [`EntropyGrouping.grouped_norm_linear`](../lean/GroupingBound.lean#L135) |
| Block estimate with a first-block correction | [`EntropyGrouping.grouped_norm_first`](../lean/GroupingBound.lean#L158) |
| Homogeneous block bound in the power coordinates | [`EntropyGrouping.grouped_norm_bound`](../lean/GroupingBound.lean#L180) |
| Power bound retaining the first-block mass | [`EntropyGrouping.grouped_first`](../lean/GroupingBound.lean#L194) |
| Homogeneous inequality for unnormalized retained arrays | [`EntropyGrouping.grouped_bound`](../lean/GroupingBound.lean#L217) |
| Identity (1.2) in the log and power conventions | [`EntropyGrouping.exponentiate_entropy`](../lean/GroupingEntropy.lean#L29) |
| Convert (1.3) to its fixed-budget power formulation | [`EntropyGrouping.equation_iff_smooth`](../lean/GroupingEntropy.lean#L62) |
| Parameter criterion for equation (86) | [`EntropyGrouping.equation_86_iff`](../lean/GroupingEntropy.lean#L80) |
| Power of a nonnegative block norm | [`EntropyGrouping.norm_power`](../lean/GroupingFacts.lean#L21) |
| Each entry is bounded by its block norm | [`EntropyGrouping.entry_le_norm`](../lean/GroupingFacts.lean#L27) |
| Lower bound k times block mass for the block norm | [`EntropyGrouping.mass_le_norm`](../lean/GroupingFacts.lean#L35) |
| A separating level follows from block order | [`EntropyGrouping.order_separates`](../lean/GroupingFacts.lean#L50) |
| Order is preserved on passing to the remaining blocks | [`EntropyGrouping.order_drop`](../lean/GroupingFacts.lean#L57) |
| Bounds for the second coordinate and the remaining entries | [`EntropyGrouping.order_second`](../lean/GroupingFacts.lean#L63) |
| Estimate a power by a linear multiple on a bounded interval | [`EntropyGrouping.power_upper`](../lean/GroupingFacts.lean#L99) |
| A bound at fixed smoothing transfers to homogeneous arrays | [`EntropyGrouping.smooth_implies_arrays`](../lean/GroupingFixed.lean#L205) |
| Equivalence of fixed-budget and homogeneous bounds | [`EntropyGrouping.smooth_iff_arrays`](../lean/GroupingFixed.lean#L237) |
| Least coefficient for the smoothed power expression | [`EntropyGrouping.smooth_least_coefficient`](../lean/GroupingFixed.lean#L247) |
| Criterion for the proposed coefficient in the power formulation | [`EntropyGrouping.smooth_criterion`](../lean/GroupingFixed.lean#L253) |
| Nonnegativity of the terminal-block gain in (3.1) | [`EntropyGrouping.endGain_nonneg`](../lean/GroupingGain.lean#L70) |
| Control one ordered block by the maximum terminal gain | [`EntropyGrouping.gain_block`](../lean/GroupingGain.lean#L78) |
| Accumulate the terminal gain bound over a tail | [`EntropyGrouping.gain_rows`](../lean/GroupingGain.lean#L87) |
| Inequality (3.3) for a normalized ordered array | [`EntropyGrouping.finite_tail`](../lean/GroupingGain.lean#L99) |
| Joint objective is bounded below | [`EntropyGrouping.joint_bddBelow`](../lean/GroupingJoint.lean#L14) |
| One value of the side information recovers ordinary smoothing | [`EntropyGrouping.joint_single`](../lean/GroupingJoint.lean#L22) |
| Rowwise comparison starting from a feasible joint competitor | [`EntropyGrouping.joint_compare`](../lean/GroupingJoint.lean#L37) |
| Corollary 4.1, upper bound for the joint infimum | [`EntropyGrouping.joint_upper`](../lean/GroupingJoint.lean#L76) |
| Corollary 4.1, sharpness by constant side information | [`EntropyGrouping.joint_least`](../lean/GroupingJoint.lean#L88) |
| Compactness of the set of feasible statistics | [`EntropyGrouping.compact_stats`](../lean/GroupingLoss.lean#L53) |
| Equality condition for the statistics | [`EntropyGrouping.stats_eq_iff`](../lean/GroupingLoss.lean#L65) |
| Convergence criterion for sequences in the compact set | [`EntropyGrouping.stats_limit_iff`](../lean/GroupingLoss.lean#L113) |
| Logarithmic and power statements are equivalent for every coefficient | [`EntropyGrouping.entropy_iff_smooth`](../lean/GroupingOptimal.lean#L10) |
| Least coefficient in the logarithmic formulation | [`EntropyGrouping.entropy_least`](../lean/GroupingOptimal.lean#L20) |
| Candidate maximizer belongs to the interval and achieves the scalar bound | [`EntropyGrouping.bestFirst_spec`](../lean/GroupingPeak.lean#L17) |
| Uniqueness of the nonnegative maximizer | [`EntropyGrouping.scalar_unique`](../lean/GroupingPeak.lean#L79) |
| Positivity of the normalizing factor | [`EntropyGrouping.rootMass_pos`](../lean/GroupingRaw.lean#L23) |
| Positive-mass retained arrays yield normalized ordered coordinates | [`EntropyGrouping.normalized_order`](../lean/GroupingRaw.lean#L37) |
| Rewrite the retained ratio in normalized coordinates | [`EntropyGrouping.ratio_eq`](../lean/GroupingRaw.lean#L54) |
| Proposition 2.2, both directions for arbitrary positive retained masses | [`EntropyGrouping.retained_extremizing_iff`](../lean/GroupingRaw.lean#L80) |
| Integer threshold for rho = 1 | [`EntropyGrouping.threshold_one`](../lean/GroupingRho.lean#L16) |
| Example 3.2, equivalent quadratic test | [`EntropyGrouping.fits_example`](../lean/GroupingRho.lean#L41) |
| The coefficient from (1.4) works for all homogeneous arrays | [`EntropyGrouping.works_upper`](../lean/GroupingSharp.lean#L25) |
| Necessary scalar inequality from a head with an increasing number of tail entries | [`EntropyGrouping.necessary`](../lean/GroupingSharp.lean#L100) |
| Sharpness of the homogeneous bound | [`EntropyGrouping.least_coefficient`](../lean/GroupingSharp.lean#L177) |
| Characterization of all admissible homogeneous coefficients | [`EntropyGrouping.works_iff`](../lean/GroupingSharp.lean#L185) |
| Criterion for the homogeneous version of (1.3) | [`EntropyGrouping.criterion`](../lean/GroupingSharp.lean#L196) |
| Pointwise capacity constraints on the retained vector | [`EntropyGrouping.retain_bounds`](../lean/GroupingSmooth.lean#L97) |
| Truncation preserves decreasing order | [`EntropyGrouping.retain_antitone`](../lean/GroupingSmooth.lean#L101) |
| Power-sum minimization by the prefix truncation in (2.1) | [`EntropyGrouping.retain_minimizes`](../lean/GroupingSmooth.lean#L113) |
| Total mass of the retained vector | [`EntropyGrouping.sum_retain`](../lean/GroupingSmooth.lean#L165) |
| Attainment of the smooth power objective | [`EntropyGrouping.smooth_isLeast`](../lean/GroupingSmooth.lean#L191) |
| Taking consecutive block sums preserves decreasing order | [`EntropyGrouping.rows_antitone`](../lean/GroupingSmooth.lean#L207) |
| Summing block totals preserves total mass | [`EntropyGrouping.sum_cells`](../lean/GroupingSmooth.lean#L213) |
| Lexicographic prefix decomposition at a cell | [`EntropyGrouping.before_cell`](../lean/GroupingSmooth.lean#L217) |
| Truncation commutes with taking block sums | [`EntropyGrouping.retain_rows`](../lean/GroupingSmooth.lean#L235) |
| First-block estimate in finite lexicographic coordinates | [`EntropyGrouping.cells_first`](../lean/GroupingSmooth.lean#L252) |
| Power estimate for a smoothed ordered subprobability | [`EntropyGrouping.grouped_smooth`](../lean/GroupingSmooth.lean#L284) |
| Specialization to probability vectors at error epsilon | [`EntropyGrouping.probability_bound`](../lean/GroupingSmooth.lean#L294) |
| Positivity of the optimal coefficient | [`EntropyGrouping.constant_pos`](../lean/GroupingStrict.lean#L13) |
| Strict inequality for finite retained arrays of positive mass | [`EntropyGrouping.cells_strict`](../lean/GroupingStrict.lean#L23) |
| Strict inequality for the smoothed power expression | [`EntropyGrouping.smooth_strict`](../lean/GroupingStrict.lean#L56) |
| Strictness in the entropy convention | [`EntropyGrouping.entropy_strict`](../lean/GroupingStrict.lean#L68) |
| Lemma 2.1, nonnegativity of each individual slack, including the last one | [`EntropyGrouping.blockSlack_nonneg`](../lean/LossTerms.lean#L24) |
| Section 3, the maximizing remainder is strictly between zero and the block size | [`EntropyGrouping.gain_witness`](../lean/LossTerms.lean#L141) |
| Section 3, the retained law at zero error including zero coordinates | [`EntropyGrouping.smooth_no_error`](../lean/Singleton.lean#L20) |
| Section 3, positive smoothed power sum and its upper bound using the size of the alphabet | [`EntropyGrouping.no_error_sandwich`](../lean/Singleton.lean#L30) |
| Example 3.2, maximality of an admissible multiple of four | [`EntropyGrouping.FourLetterTable.last_fit`](../lean/Illustration.lean#L24) |
| Example 3.2, radical formula for the ratio deficit | [`EntropyGrouping.FourLetterTable.ratio_closed`](../lean/Illustration.lean#L46) |
| Example 3.2, positivity of both normalizing scales | [`EntropyGrouping.FourLetterTable.scale_pos`](../lean/Illustration.lean#L62) |
| Example 3.2, expression for the normalized deficit | [`EntropyGrouping.FourLetterTable.relative_closed`](../lean/Illustration.lean#L66) |
| Example 3.2, total mass and power sum of the padded normalized blocks | [`EntropyGrouping.FourLetterTable.model_mass`](../lean/Illustration.lean#L130) |
| Example 3.2, sum of norms and power sum give the displayed trial ratio | [`EntropyGrouping.FourLetterTable.model_ratio`](../lean/Illustration.lean#L146) |
| Example 3.2, two rational square-root enclosures certify a strict half-unit rounding bound | [`EntropyGrouping.FourLetterTable.row_from_bounds`](../lean/Illustration.lean#L172) |
| Section 3 and Theorem 3.1, strict agreement of row-major positions with lexicographic order | [`EntropyGrouping.FiniteCap.position_strict`](../lean/CapDomain.lean#L23) |
| Section 3 and Theorem 3.1, conversion from a cell sum to a sum over letter positions | [`EntropyGrouping.FiniteCap.position_sum`](../lean/CapDomain.lean#L34) |
| Section 3 and Theorem 3.1, a sum over the first N positions including non-full final blocks | [`EntropyGrouping.FiniteCap.prefix_sum`](../lean/CapDomain.lean#L42) |
| Section 3 and Theorem 3.1, a constant on the N admissible positions has total weight N times that constant | [`EntropyGrouping.FiniteCap.prefix_const`](../lean/CapDomain.lean#L52) |
| Section 3 and Theorem 3.1, the padded grid can hold every admissible letter | [`EntropyGrouping.FiniteCap.fits`](../lean/CapDomain.lean#L56) |
| Section 3 and Theorem 3.1, probability normalization gives the coordinate bounds | [`EntropyGrouping.FiniteCap.source_of_mass`](../lean/CapDomain.lean#L72) |
| Section 3 and Theorem 3.1, nonemptiness of the ordered simplex for every positive alphabet cap | [`EntropyGrouping.FiniteCap.source_exists`](../lean/CapDomain.lean#L79) |
| Section 3 and Theorem 3.1, compactness of the ordered simplex with a prescribed support bound | [`EntropyGrouping.FiniteCap.compact_sources`](../lean/CapDomain.lean#L92) |
| Section 3 and Theorem 3.1, continuity of the retained power sum | [`EntropyGrouping.FiniteCap.smooth_continuous`](../lean/CapDomain.lean#L100) |
| Section 3 and Theorem 3.1, strict positivity of the denominator with positive retained mass | [`EntropyGrouping.FiniteCap.smooth_pos`](../lean/CapDomain.lean#L109) |
| Section 3 and Theorem 3.1, finite cells recovered from a zero extension | [`EntropyGrouping.FiniteCap.view_unpack`](../lean/CapProfile.lean#L26) |
| Section 3 and Theorem 3.1, sum over the grid expressed in blocks | [`EntropyGrouping.FiniteCap.view_sum`](../lean/CapProfile.lean#L29) |
| Section 3 and Theorem 3.1, zero extension preserves the sum over available positions | [`EntropyGrouping.FiniteCap.unpack_sum`](../lean/CapProfile.lean#L34) |
| Section 3 and Theorem 3.1, zero extension preserves the two order conditions on the array | [`EntropyGrouping.FiniteCap.unpack_order`](../lean/CapProfile.lean#L39) |
| Section 3 and Theorem 3.1, identity between the original smooth entropy ratio and the normalized retained array score | [`EntropyGrouping.FiniteCap.ratio_unpacked`](../lean/CapProfile.lean#L68) |
| Section 3 and Theorem 3.1, each letter strictly before a positive retained letter is kept in full | [`EntropyGrouping.FiniteCap.before_last`](../lean/CapProfile.lean#L87) |
| Section 3 and Theorem 3.1, bound on discarded mass before the final retained letter | [`EntropyGrouping.FiniteCap.discard_bound`](../lean/CapProfile.lean#L104) |
| Section 3 and Theorem 3.1, finite constraints on the normalized profile inherited from the original probability source | [`EntropyGrouping.FiniteCap.profile_of_source`](../lean/CapProfile.lean#L136) |
| Section 3 and Theorem 3.1, a sequence of maximizing profiles with any positive alphabet cap, padded with zero rows | [`EntropyGrouping.FiniteCap.maximizing_profiles`](../lean/CapProfile.lean#L178) |
| Section 3 and Theorem 3.1, the limiting distinguished mass lies strictly between zero and one for block size greater than one | [`EntropyGrouping.FiniteCap.peak_range`](../lean/CapPowers.lean#L31) |
| Section 3 and Theorem 3.1, the limiting sum of block norms is positive | [`EntropyGrouping.FiniteCap.top_pos`](../lean/CapPowers.lean#L47) |
| Section 3 and Theorem 3.1, strict positivity of the coefficient of v_N | [`EntropyGrouping.FiniteCap.slope_pos`](../lean/CapPowers.lean#L52) |
| Section 3 and Theorem 3.1, value at the unique scalar maximum | [`EntropyGrouping.FiniteCap.peak_identity`](../lean/CapPowers.lean#L56) |
| Section 3 and Theorem 3.1, agreement of the affine representation of A_* with the formula in the theorem | [`EntropyGrouping.FiniteCap.top_formula`](../lean/CapPowers.lean#L61) |
| Section 3 and Theorem 3.1, factorization of the power into a linear factor and a power of exponent d minus one | [`EntropyGrouping.FiniteCap.power_mul`](../lean/CapPowers.lean#L83) |
| Section 3 and Theorem 3.1, supporting line inequality at every nonnegative point | [`EntropyGrouping.FiniteCap.tangent`](../lean/CapPowers.lean#L86) |
| Section 3 and Theorem 3.1, the scalar contribution does not exceed the limiting coefficient | [`EntropyGrouping.FiniteCap.scalar_peak`](../lean/CapPowers.lean#L101) |
| Section 3 and Theorem 3.1, C_N does not exceed the universal coefficient | [`EntropyGrouping.FiniteCap.optimum_upper`](../lean/CapPowers.lean#L108) |
| Section 3 and Theorem 3.1, split any transformed mass at the first block | [`EntropyGrouping.FiniteCap.rest_sum`](../lean/CapTail.lean#L30) |
| Section 3 and Theorem 3.1, mass beyond the first block for a normalized vector | [`EntropyGrouping.FiniteCap.tail_mass_eq`](../lean/CapTail.lean#L38) |
| Section 3 and Theorem 3.1, exact ratio in terms of the first block and the energy in its tail | [`EntropyGrouping.FiniteCap.score_split`](../lean/CapTail.lean#L42) |
| Section 3 and Theorem 3.1, the last entry of the first block bounds each later letter | [`EntropyGrouping.FiniteCap.rest_bounds`](../lean/CapTail.lean#L50) |
| Section 3 and Theorem 3.1, tail letters vanish outside the alphabet cap | [`EntropyGrouping.FiniteCap.prefix_rest`](../lean/CapTail.lean#L65) |
| Section 3 and Theorem 3.1, zero-error bounds for the largest tail mass and the power sum using the original cap | [`EntropyGrouping.FiniteCap.finite_zero`](../lean/CapTail.lean#L69) |
| Section 3 and Theorem 3.1, positive-error lower bound on normalized letters before the cut | [`EntropyGrouping.FiniteCap.first_block_bound`](../lean/CapTail.lean#L103) |
| Section 3 and Theorem 3.1, the minimum of the first block does not exceed the second entry | [`EntropyGrouping.FiniteCap.last_le_second`](../lean/CapTail.lean#L120) |
| Section 3 and Theorem 3.1, positive-error lower bounds with the one potentially partial letter charged separately | [`EntropyGrouping.FiniteCap.finite_positive`](../lean/CapTail.lean#L125) |
| Section 3 and Theorem 3.1, bound on the excess of the first block norm over the leading letter | [`EntropyGrouping.FiniteCap.first_correction`](../lean/CapGap.lean#L31) |
| Section 3 and Theorem 3.1, the off-leading mass in the first block is bounded below by its smallest entry times B minus one | [`EntropyGrouping.FiniteCap.first_width`](../lean/CapGap.lean#L54) |
| Section 3 and Theorem 3.1, lower bound for the loss of block norm with an explicit coefficient | [`EntropyGrouping.FiniteCap.cost_bound`](../lean/CapGap.lean#L64) |
| Section 3 and Theorem 3.1, one-sided finite loss bound from the tangent inequality and the optimal scalar coefficient | [`EntropyGrouping.FiniteCap.lower_loss`](../lean/CapGap.lean#L81) |
| Section 3 and Theorem 3.1, a common positive rescaling cancels when passing to normalized letters | [`EntropyGrouping.FiniteCap.normalize_scaled`](../lean/CapFill.lean#L24) |
| Section 3 and Theorem 3.1, completing the source without increasing the cap or breaking monotone order | [`EntropyGrouping.FiniteCap.fill_source`](../lean/CapFill.lean#L38) |
| Section 3 and Theorem 3.1, greedy truncation recovers the prescribed prefix, including a partially filled last block | [`EntropyGrouping.FiniteCap.fill_retained`](../lean/CapFill.lean#L73) |
| Section 3 and Theorem 3.1, equation (3.4) is sufficient to realize a normalized profile on at most N positions | [`EntropyGrouping.FiniteCap.realize_profile`](../lean/CapFill.lean#L116) |
| Section 3 and Theorem 3.1, nonnegativity of entries in the test family | [`EntropyGrouping.FiniteCap.flat_nonneg`](../lean/CapFlat.lean#L26) |
| Section 3 and Theorem 3.1, the test family has nonincreasing entries | [`EntropyGrouping.FiniteCap.flat_order`](../lean/CapFlat.lean#L31) |
| Section 3 and Theorem 3.1, sum of any transform vanishing at zero for the one-heavy-letter family | [`EntropyGrouping.FiniteCap.flat_sum`](../lean/CapFlat.lean#L40) |
| Section 3 and Theorem 3.1, sum of a constant partially filled block | [`EntropyGrouping.FiniteCap.partial_sum`](../lean/CapFlat.lean#L54) |
| Section 3 and Theorem 3.1, norm of a constant partially filled block | [`EntropyGrouping.FiniteCap.partial_norm`](../lean/CapFlat.lean#L63) |
| Section 3 and Theorem 3.1, lower bound on total block norm in the maximizing residue class | [`EntropyGrouping.FiniteCap.flat_grouped`](../lean/CapFlat.lean#L72) |
| Section 3 and Theorem 3.1, nonasymptotic upper bound for the loss of C_N whenever the test profile fits | [`EntropyGrouping.FiniteCap.flat_bound`](../lean/CapFlat.lean#L124) |
| Section 3 and Theorem 3.1, positivity of v_N for N positive | [`EntropyGrouping.FiniteCap.scale_pos`](../lean/CapScale.lean#L23) |
| Section 3 and Theorem 3.1, v_N tends to zero in both error regimes | [`EntropyGrouping.FiniteCap.scale_limit`](../lean/CapScale.lean#L33) |
| Section 3 and Theorem 3.1, exact power identity for the positive-error scale | [`EntropyGrouping.FiniteCap.scale_power`](../lean/CapScale.lean#L49) |
| Section 3 and Theorem 3.1, strict separation of two convergent scalar sequences with different limits | [`EntropyGrouping.FiniteCap.smaller_eventually`](../lean/CapScale.lean#L59) |
| Section 3 and Theorem 3.1, positive powers preserve a limit of zero | [`EntropyGrouping.FiniteCap.power_zero`](../lean/CapScale.lean#L66) |
| Section 3 and Theorem 3.1, integer rounding preserves the scaled number of letters | [`EntropyGrouping.FiniteCap.blocks_limit`](../lean/CapScale.lean#L79) |
| Section 3 and Theorem 3.1, height and length limits with a prescribed last-block residue | [`EntropyGrouping.FiniteCap.rounding`](../lean/CapScale.lean#L96) |
| Section 3 and Theorem 3.1, eventual feasibility of (3.4) and strict room for padding, at each fixed factor c greater than one | [`EntropyGrouping.FiniteCap.capacity`](../lean/CapFit.lean#L23) |
| Section 3 and Theorem 3.1, test sources with tail height asymptotic to c times v_N and the matching upper bound | [`EntropyGrouping.FiniteCap.matching_family`](../lean/CapFit.lean#L82) |
| Section 3 and Theorem 3.1, convergence of the finite maximum to the universal coefficient | [`EntropyGrouping.FiniteCap.optimum_limit`](../lean/CapFit.lean#L102) |
| Section 3 and Theorem 3.1, limits of the leading entries, remaining mass and first loss multiplier for extremizing sequences | [`EntropyGrouping.FiniteCap.profile_limits`](../lean/CapLimits.lean#L24) |
| Section 3 and Theorem 3.1, the lower bound has two coefficients tending to the asserted constants | [`EntropyGrouping.FiniteCap.lower_coefficients`](../lean/CapLimits.lean#L77) |
| Section 3 and Theorem 3.1, simultaneous approximation of the two leading coefficients by sending c down to one | [`EntropyGrouping.FiniteCap.near_one`](../lean/CapLaw.lean#L23) |
| Section 3 and Theorem 3.1, upper bound on the loss to arbitrary tolerance in both terms | [`EntropyGrouping.FiniteCap.upper_with_tolerance`](../lean/CapLaw.lean#L35) |
| Section 3 and Theorem 3.1, lower bound on the loss to arbitrary tolerance in both terms | [`EntropyGrouping.FiniteCap.lower_with_tolerance`](../lean/CapLaw.lean#L51) |
| Section 3 and Theorem 3.1, equation (3.2) as a zero limit after division by the sum of the two scales | [`EntropyGrouping.FiniteCap.loss_asymptotic`](../lean/CapLaw.lean#L63) |
| Section 3 and Theorem 3.1, which leading coefficients survive below, at and above rho equal to one | [`EntropyGrouping.FiniteCap.leading_cases`](../lean/CapRates.lean#L28) |
| Section 3 and Theorem 3.1, the combined leading coefficient is strictly positive | [`EntropyGrouping.FiniteCap.leading_pos`](../lean/CapRates.lean#L42) |
| Section 3 and Theorem 3.1, limit after division by v_N to the smaller of the two exponents | [`EntropyGrouping.FiniteCap.leading_limit`](../lean/CapRates.lean#L48) |
| Section 3 and Theorem 3.1, the dependence of v_N on the cap as an exact power law | [`EntropyGrouping.FiniteCap.scale_exact`](../lean/CapRates.lean#L75) |
| Section 3 and Theorem 3.1, strict positivity of the factor multiplying the scale | [`EntropyGrouping.FiniteCap.scaleConstant_pos`](../lean/CapRates.lean#L84) |
