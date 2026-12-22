# Verification record

Version 1.2.0 · [Manifest](manifest.json) · [SHA-256 inventory](SHA256SUMS) · [How to reproduce the checks](../docs/reproducibility.md)

| Check | Result |
| --- | --- |
| [Fresh build](lean.log) | 37 modules built from the pinned Lean and Mathlib sources with cached dependencies |
| Axiom audit | 183 declarations. None uses an axiom outside `propext`, `Quot.sound`, `Classical.choice`. 1 of these reports list no axioms |
| Independent comparison | `Lake.Check` matched the 26 selected statements and their referenced definitions |
| Kernel replay | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Finite examples](computations.log) | The recorded output agrees with the new run |
| [Manuscript](paper.log) | Tectonic compiled the manuscript from source and again from a fresh extraction |
| [Margins](../scripts/check_pdf.py) | All 8 pages passed the one-inch check, including running heads and page numbers |

The separate `Challenge.lean` file contains 26 deliberate placeholders. The solution imports none of them. The comparison used the public Lake libraries and Lean kernel on Windows. The optional Linux comparator has its own CI output. The [theorem map](../docs/theorem-map.md) describes the relation of the formal statements to the mathematics in the paper.

Run `python scripts/verify_release.py` to check the file inventory. The manifest covers the source files, PDF and logs. The checksum list also covers the manifest and excludes itself. Checksums establish file identity. They make no claim about mathematical novelty or peer review.

## Two source archives

The release attachment `paper-source.zip` contains the TeX sources of the article. Its SHA-256 is `e47d1a7908ae940380b62fb14f1d18db955ad52e9bd7117acb88e8e8a24b2aac`.

Running `python scripts/package_arxiv.py --test` creates the separate combined manuscript and software archive. The resulting `SmoothGrouping-arXiv.zip` has 60 files. Its SHA-256 is `d4787f9fb17be26def3e64ba0a2a4e841ebc8ca0d99ad4e69ee8fd6da4f5e21c`.
