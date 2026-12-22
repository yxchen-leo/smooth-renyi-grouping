# Paper and Lean correspondence

[Paper](../output/pdf/SmoothGrouping.pdf) · [Independent statements](../lean/Challenge.lean) · [Proofs](../lean/Solution.lean) · [Axiom audit](../lean/Audit.lean) · [Verification](../verification/README.md)

## Which question is answered?

[Saito and Joudeh, Proposition 3](https://arxiv.org/pdf/2510.09015v1#page=10) proves (86) for blocks of two. Their [conclusion](https://arxiv.org/pdf/2510.09015v1#page=17) raises the extension to other group sizes. Our (1.3) is that proposed inequality. Take $B$ to be the integer part of $2^D$ for a nonnegative distortion threshold $D$. Every positive integer $B$ arises by taking $D$ equal to the base-two logarithm of $B$. The right side uses the actual block size. The formal predicate `Equation86` keeps the logarithm and the infimum over all subprobabilities of mass at least $1-\varepsilon$. Theorem 1.1 determines the full range of this extension. Example 1.2 uses three-symbol groups and zero error.

[GroupingSpec](../lean/GroupingSpec.lean) uses `Antitone` on the lexicographic index for a block and a position in the block. This allows ties. The number of blocks is positive. Padding a partial block with zeros leaves the two optimization problems unchanged. Feasible mass at a new position is forced to zero, and dropping those positions recovers the original competitors. The paper explains this identification. The Lean input is the padded vector.

## The alphabet bound in Theorem 3.1

[CapDomain](../lean/CapDomain.lean) puts the cap on the original probability vector. Zero-based positions $N$ and above carry zero mass. Extra blocks supply padding and cannot store discarded mass. The theorem `optimum_attained` gives a maximum on this closed ordered simplex for every positive $N$.

[CapLaw](../lean/CapLaw.lean) states (3.2) as a limit. The residual after subtracting both displayed terms is divided by $v_N+v_N^\rho$. For $\rho\ne1$ the remainder can dominate the smaller summand. [CapRates](../lean/CapRates.lean) proves the limit with a positive leading constant for the appropriate power of $N$. The case $B=1$ at zero error is separate.

## Independent statements

[Challenge](../lean/Challenge.lean) contains only the problem data and 26 statements with placeholders. [Solution](../lean/Solution.lean) imports their proofs. The [complete index](lean-index.md) links each statement and all 157 supporting declarations to their proof lines.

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
| Lemma 2.1 and equation (2.3), exact telescoping for every finite positive block count | [LossTerms](../lean/LossTerms.lean) | `EntropyGrouping.slack_decomposition` |
| Proposition 2.2 and equation (2.4), the three nonnegative summands of the exact deficit | [LossTerms](../lean/LossTerms.lean) | `EntropyGrouping.loss_decomposition` |
| Section 3, equation (3.1), strict positivity of both the last-block gain and the remaining coefficient for B greater than one | [LossTerms](../lean/LossTerms.lean) | `EntropyGrouping.endGain_strict` |
| Section 3, exact maximum for block size one and zero error on at most N letters, including N equal to one | [Singleton](../lean/Singleton.lean) | `EntropyGrouping.singleton_max` |
| Example 3.2, coefficient, extremal mass, upper bound, terminal gain, residual coefficient and maximum | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.example_constants` |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 100 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.zero_100` |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 10000 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.zero_10000` |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 1000000 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.zero_1000000` |
| Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 100000000 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.zero_100000000` |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 100 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.quarter_100` |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 10000 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.quarter_10000` |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 1000000 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.quarter_1000000` |
| Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 100000000 | [Illustration](../lean/Illustration.lean) | `EntropyGrouping.FourLetterTable.quarter_100000000` |
| Section 3 and Theorem 3.1, the maximum C_N is attained on the ordered probability simplex up to the alphabet cap | [CapDomain](../lean/CapDomain.lean) | `EntropyGrouping.FiniteCap.optimum_attained` |
| Section 3 and Theorem 3.1, equation (3.2) for every B greater than one, every positive rho and every fixed error in [0,1) | [CapLaw](../lean/CapLaw.lean) | `EntropyGrouping.FiniteCap.finite_alphabet_asymptotic` |
| Section 3 and Theorem 3.1, positive limiting coefficient for the two stated powers of N at zero and positive error | [CapRates](../lean/CapRates.lean) | `EntropyGrouping.FiniteCap.power_law` |
| Example 3.2, the leading loss divided by v_N tends to two for B equal to four and rho equal to one | [CapRates](../lean/CapRates.lean) | `EntropyGrouping.FiniteCap.four_letter_limit` |

## Interpretation

* The loss identity in (2.4) holds on retained arrays. The truncation and ratio lemmas relate those arrays to a source. Proposition 2.2 allows zero padding to at least two blocks.
* Each table entry in Example 3.2 gives a largest admissible tail and a rounded ratio for that construction. The table does not give the maximum over all sources of the same size. The extra pair of trials at $N=10^{12}$ is computed by Python.
* Corollary 4.1 uses one global error budget. Its Lean statement uses the power sum that appears in the conditional entropy definition.
