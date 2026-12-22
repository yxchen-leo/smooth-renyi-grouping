# Sharp constants for grouping smooth Rényi entropy

**Chen Yanxi** · Lean 4.35.0 · [Release v1.2.0](https://github.com/yxchen-leo/smooth-renyi-grouping/releases/tag/v1.2.0) · [Manuscript](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/cfa890068b687441dd914c19ae1efab235557db4/output/pdf/SmoothGrouping.pdf) · [Complete development](https://github.com/yxchen-leo/smooth-renyi-grouping/tree/cfa890068b687441dd914c19ae1efab235557db4)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/cfa890068b687441dd914c19ae1efab235557db4/docs/theorem-map.md)

For each block size and smoothing level we find the optimal coefficient for grouping smooth Rényi entropy. For block sizes greater than one we prove the leading deficit under an input alphabet bound. The loss has different powers of the alphabet size at zero error and at each fixed positive error.

Let $p$ be a finite probability vector in nonincreasing order and $B\ge1$ an integer. Form $G_Bp$ by summing consecutive blocks of $B$ entries, padding the final block with zeros. Smoothing retains mass at least $1-\varepsilon$ without renormalizing it. The logarithm in the entropy is base two.

Let $s=1-\varepsilon$, $d=1+\rho$, $h=\rho/d$, $k=B^{-h}$ and $F(p)=2^{\rho H^\varepsilon_{1/d}(p)}$. For each $\rho>0$ and each fixed $0\le\varepsilon<1$, the following inequality holds with the least possible coefficient $C_{B,\rho}$ over all finite sources of this form.

$$
 F(G_Bp)\le s+C_{B,\rho}F(p),\qquad
 C_{B,\rho}=\frac{k^d}{(1-(1-k)^{1/h})^{d-1}}.
$$

No finite source attains the sharp ratio. The coefficient $(2/B)^\rho$ proposed for general block sizes works exactly when $B^{-h}+2^{-h}\ge1$. At $B=3$, $\rho=5$ and zero smoothing the source $(531441,1,1,1)/531444$ violates the proposed extension. The result for $B=2$ in [Saito and Joudeh, Proposition 3](https://arxiv.org/pdf/2510.09015v1#page=10) is preserved.

For $B>1$ the loss incurred by limiting the input alphabet to $N$ letters has a different leading power of $N$ at positive smoothing. Theorem 3.1 gives both the exponent and its coefficient.

For the finite-alphabet problem the cap applies to the initial source, before smoothing. The proof treats zero error and a fixed positive error separately. All logarithms in the definition of entropy are to base two.

## Compared statements

- `SmoothGroupingClaim.optimum`. Theorem 1.1, least constant in (1.5) at every fixed smoothing level.
- `SmoothGroupingClaim.criterion86`. Theorem 1.1, equivalence of (1.3) for every source and (1.6).
- `SmoothGroupingClaim.nonattainment`. Theorem 1.1, strict inequality for every finite source at the least constant.
- `SmoothGroupingClaim.thresholdOne`. After Theorem 1.1, (1.3) at rho = 1 holds for all sources exactly for B at most 11.
- `SmoothGroupingClaim.fourLetters`. Example 1.2, the decreasing four-letter law, grouping and violation with ordinary Rényi entropy.
- `SmoothGroupingClaim.extremizing`. Proposition 2.2 for ordered retained arrays of positive mass.
- `SmoothGroupingClaim.finiteTail`. The lower bound (3.3) in the proof of Theorem 3.1.
- `SmoothGroupingClaim.exampleFit`. Example 3.2, the exact capacity test for the discarded tail at error 1/4.
- `SmoothGroupingClaim.conditional`. Corollary 4.1, optimal coefficient for the power functional with one joint budget.
- `EntropyGrouping.slack_decomposition`. Lemma 2.1 and equation (2.3), exact telescoping for every finite positive block count.
- `EntropyGrouping.loss_decomposition`. Proposition 2.2 and equation (2.4), the three nonnegative summands of the exact deficit.
- `EntropyGrouping.endGain_strict`. Section 3, equation (3.1), strict positivity of both the last-block gain and the remaining coefficient for B greater than one.
- `EntropyGrouping.singleton_max`. Section 3, exact maximum for block size one and zero error on at most N letters, including N equal to one.
- `EntropyGrouping.FourLetterTable.example_constants`. Example 3.2, coefficient, extremal mass, upper bound, terminal gain, residual coefficient and maximum.
- `EntropyGrouping.FourLetterTable.zero_100`. Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 100.
- `EntropyGrouping.FourLetterTable.zero_10000`. Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 10000.
- `EntropyGrouping.FourLetterTable.zero_1000000`. Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 1000000.
- `EntropyGrouping.FourLetterTable.zero_100000000`. Example 3.2, six-place rounding and largest admissible length at error zero and alphabet size 100000000.
- `EntropyGrouping.FourLetterTable.quarter_100`. Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 100.
- `EntropyGrouping.FourLetterTable.quarter_10000`. Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 10000.
- `EntropyGrouping.FourLetterTable.quarter_1000000`. Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 1000000.
- `EntropyGrouping.FourLetterTable.quarter_100000000`. Example 3.2, six-place rounding and largest admissible length at error one quarter and alphabet size 100000000.
- `EntropyGrouping.FiniteCap.optimum_attained`. Section 3 and Theorem 3.1, the maximum C_N is attained on the ordered probability simplex up to the alphabet cap.
- `EntropyGrouping.FiniteCap.finite_alphabet_asymptotic`. Section 3 and Theorem 3.1, equation (3.2) for every B greater than one, every positive rho and every fixed error in [0,1).
- `EntropyGrouping.FiniteCap.power_law`. Section 3 and Theorem 3.1, positive limiting coefficient for the two stated powers of N at zero and positive error.
- `EntropyGrouping.FiniteCap.four_letter_limit`. Example 3.2, the leading loss divided by v_N tends to two for B equal to four and rho equal to one.

Sources use ordered arrays padded with zeros. For an input cap N the sources vanish from zero-based position N onwards before truncation. The compact finite maximum uses N + 2 whole blocks. Section 5 explains the identification with shorter vectors. Proposition 2.2 uses retained arrays after padding. The conditional inequality uses its power form. Example 3.2 concerns the displayed family of trials. The table gives no claim to finite optimality. The two extra numerical checks at N = 10^12 are separate Python calculations.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 26 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/cfa890068b687441dd914c19ae1efab235557db4/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/cfa890068b687441dd914c19ae1efab235557db4/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
