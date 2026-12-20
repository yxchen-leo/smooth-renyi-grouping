# Sharp constants for grouping smooth Rényi entropy

**Chen Yanxi** · Lean 4.35.0 · [Release v1.1.0](https://github.com/yxchen-leo/smooth-renyi-grouping/releases/tag/v1.1.0) · [Manuscript](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/e2d444bb9bface40db266e525e4ec506580ed5ea/output/pdf/SmoothGrouping.pdf) · [Complete development](https://github.com/yxchen-leo/smooth-renyi-grouping/tree/e2d444bb9bface40db266e525e4ec506580ed5ea)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/e2d444bb9bface40db266e525e4ec506580ed5ea/docs/theorem-map.md)

Sharp constants for grouping a decreasing finite source in smooth Rényi entropy. The results characterize the exact range of a proposed inequality, give a four-letter counterexample and prove nonattainment, stability, a finite tail bound, an example size criterion and optimality under joint smoothing with side information.

For an integer $B$ at least one, take consecutive blocks of $B$ letters in decreasing order and sum their probabilities. Ties are allowed. Fix $\rho>0$ and $0\leq\varepsilon<1$. Smoothing keeps mass at least $1-\varepsilon$ without renormalizing. At order $1/(1+\rho)$ take the base-two exponential of $\rho$ times the entropy. The first statement gives the least coefficient multiplying the input value when the additive term is $1-\varepsilon$.

[Saito and Joudeh](https://arxiv.org/pdf/2510.09015v1#page=10) proved (86) for groups of two. The [conclusion](https://arxiv.org/pdf/2510.09015v1#page=17) asks about general groups. The proposed coefficient $(2/B)^\rho$ works precisely when $B^{-h}+2^{-h}\geq 1$, where $h=\rho/(1+\rho)$. The failure at $B=3$ and $\rho=5$ uses zero smoothing. It leaves the proved two-symbol case intact.

The extremizing criterion concerns the two largest normalized roots of the retained probabilities. The first must tend to the scalar maximizer and the second to zero. The tail inequality estimates the loss after the first block. The numerical size condition uses $B=4$, $\rho=1$ and error one quarter. The conditional result allows separate orderings of the rows under a single joint budget. The truncation principle is due to Koga. The conditional convention is Kuzuoka's.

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

Lean uses ordered finite arrays of whole blocks. The conversion by zero padding is explained in Section 5. Proposition 2.2 uses retained arrays with at least two blocks after padding. The conditional result uses the power form. In Theorem 3.1 the estimate (3.3) is formalized. The asymptotic formula (3.2), the one-letter-block finite-size remark and the construction leading to the table have paper arguments. Numerical values are computed separately.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 9 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/e2d444bb9bface40db266e525e4ec506580ed5ea/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/e2d444bb9bface40db266e525e4ec506580ed5ea/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
