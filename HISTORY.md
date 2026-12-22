# Version history

## Repository release v1.2.0 · 22 December 2026

Lean now proves the finite-alphabet asymptotic in Theorem 3.1, the leading power at both error regimes and the exact singleton-block formula at zero error. It also verifies the two loss identities, the optimal terminal gain and all eight rounded entries in Example 3.2.

The eight-page manuscript gives the matching construction with a fixed slack factor, then lets it tend to one. The cap remains on the source before truncation. The revised interface compares 26 statements and the audit covers 183 declarations in 37 modules.

## Repository release v1.1.0 · 20 December 2026

Added formal proofs of nonattainment, the description of extremizing sequences, the terminal-block estimate, the numerical threshold at unit rho, the example capacity test and the side-information result with one joint constraint. The four-letter counterexample now has its own comparison. The specification and solution are checked independently in Lean 4.35.0. There are nine comparisons and 82 axiom reports.

The eight-page revision explains the three losses, the endpoint correction and the distribution of retained mass across rows. The finite-alphabet expansion (3.2) remains a paper result. Both the TeX archive and the Lean proof exports are rebuilt in continuous integration.

## Repository release v1.0.1 · 18 December 2026

Specify the block size, zero padding, smoothing convention and sharpness for finite sources. Distinguish the formal optimum from the paper proof of nonattainment. The manuscript and proof sources are unchanged from v1.0.0.

## 1.0.0 · 18 December 2026

First standalone edition of *Sharp constants for grouping smooth Rényi entropy*.

For each fixed error level, we determine the least coefficient for grouping consecutive symbols of a decreasing source in the exponentiated smooth Rényi entropy. We characterize near equality and compute the leading loss under an input alphabet bound.

This is the first standalone release of the grouping study. The question comes from the proposed extension in the [conclusion of the cited paper](https://arxiv.org/pdf/2510.09015v1#page=17).

The [tagged release](https://github.com/yxchen-leo/smooth-renyi-grouping/releases/tag/v1.0.0) includes the PDF and a TeX archive. The [verification manifest](verification/manifest.json) identifies the checked files, toolchain and scope. The release date follows the author's local calendar.
