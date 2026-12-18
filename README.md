# Sharp constants for grouping smooth Rényi entropy

**Chen Yanxi** · Research paper and companion software · Repository v1.0.1 · 7 pages · 18 December 2026

[Read the paper](output/pdf/SmoothGrouping.pdf) · [TeX source](paper/main.tex) · [Lean statements](lean/Challenge.lean) · [Proofs](lean/Solution.lean) · [Releases](https://github.com/yxchen-leo/smooth-renyi-grouping/releases) · [BibTeX](citation.bib)

Let $p$ be a finite probability vector in nonincreasing order and $B\ge1$ an integer. Form $G_Bp$ by summing consecutive blocks of $B$ entries, padding the final block with zeros. Smoothing retains mass at least $1-\varepsilon$ without renormalizing it. The logarithm in the entropy is base two.

Let $s=1-\varepsilon$, $d=1+\rho$, $h=\rho/d$, $k=B^{-h}$ and $F(p)=2^{\rho H^\varepsilon_{1/d}(p)}$. For each $\rho>0$ and each fixed $0\le\varepsilon<1$, the following inequality holds with the least possible coefficient $C_{B,\rho}$ over all finite sources of this form.

$$
 F(G_Bp)\le s+C_{B,\rho}F(p),\qquad
 C_{B,\rho}=\frac{k^d}{(1-(1-k)^{1/h})^{d-1}}.
$$

No finite source attains the sharp ratio. The coefficient $(2/B)^\rho$ proposed for general block sizes works exactly when $B^{-h}+2^{-h}\ge1$. At $B=3$, $\rho=5$ and zero smoothing the source $(531441,1,1,1)/531444$ violates the proposed extension. The result for $B=2$ in [Saito and Joudeh, Proposition 3](https://arxiv.org/pdf/2510.09015v1#page=10) is preserved.

For $B>1$ the loss incurred by limiting the input alphabet to $N$ letters has a different leading power of $N$ at positive smoothing. Theorem 3.1 gives both the exponent and its coefficient.

## What has been checked

**Lean 4.34.1** covers Theorem 1.1 on the optimal coefficient and validity threshold, and Example 1.2.

Lean handles finite arrays padded to whole blocks. The strict nonattainment clause, extremizing sequences, the finite-alphabet asymptotic and the extension to side information are proved in the manuscript.

See the [theorem map](docs/theorem-map.md) for all 11 audited declarations, the [proof outline](docs/proof-outline.md) for the paper argument and the [verification record](verification/README.md) for the tests and their limits.

## Reproduce the checks

From a checkout with Python 3.10 or later, run

```sh
python -B scripts/verify_all.py --quick
```

This verifies the recorded digests, source inventory, finite computations and TeX archive. For the Lean rebuild, fresh kernel replay and PDF build, follow [the full instructions](docs/reproducibility.md). The automated GitHub workflow runs the quick checks only.

## Attribution and citation

Saito and Joudeh proved the two-symbol case. Koga supplied the majorization formula. Kuzuoka introduced the conditional convention used in Section 4.

This is an author release with extensive AI assistance. See [contributions and prior work](docs/contributions.md), [version history](HISTORY.md) and [Lean metadata](formalization.yaml). No independent peer review or priority determination is claimed.

Use [CITATION.cff](CITATION.cff) or the [BibTeX entries](citation.bib). The original software is distributed under [Apache-2.0](LICENSE). The manuscript, TeX sources and PDF are [all rights reserved](paper/RIGHTS.md). See [NOTICE](NOTICE) for attribution and exclusions.
