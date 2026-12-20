# Sharp constants for grouping smooth Rényi entropy

**Chen Yanxi** · Research paper and companion software · Repository v1.1.0 · 8 pages · 20 December 2026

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

Lean 4.35.0 proves the sharp bound, strictness on every finite source, the validity threshold, the four-letter violation and the characterization of sequences approaching equality for retained arrays. The conditional version has a single error budget across the values of the side information.

For Theorem 3.1, Lean proves the finite tail bound (3.3). The asymptotic formula (3.2) has a paper proof. The size test in Example 3.2 is formalized, and a [separate computation](computations/README.md) evaluates that family.

See the [theorem map](docs/theorem-map.md) for the nine independently compared statements and 73 supporting declarations, the [proof outline](docs/proof-outline.md) for the argument, and the [verification record](verification/README.md) for replay and build results.

## Reproduce the checks

From the root of a clean checkout, use Python 3.10 or later.

```sh
python -B scripts/verify_all.py --quick
```

This checks the inventory and finite calculations and creates the source archive. For the full Lean and TeX runs, see the [instructions](docs/reproducibility.md). [Continuous integration](.github/workflows/verify.yml) builds the manuscript and the proofs in separate jobs.

## Attribution and citation

Saito and Joudeh proved the case of blocks of two. Koga supplied the majorization formula. Kuzuoka introduced the conditional convention used in Section 4.

This is an author release with extensive AI assistance. See [contributions and prior work](docs/contributions.md), [version history](HISTORY.md) and [Lean metadata](formalization.yaml). No independent peer review or priority determination is claimed.

Use [CITATION.cff](CITATION.cff) or the [BibTeX entries](citation.bib). The original software is distributed under [Apache-2.0](LICENSE). The manuscript, TeX sources and PDF are [all rights reserved](paper/RIGHTS.md). See [NOTICE](NOTICE) for attribution and exclusions.
