# Verification record

Repository release v1.0.1 updates the documentation. The logs describe the unchanged paper, computation and Lean sources of version 1.0.0. The [manifest](manifest.json) gives the pinned versions and scope. [SHA256SUMS](SHA256SUMS) covers the released files except itself. Generated caches and build outputs under `build/` are excluded.

| Record | What was run |
|---|---|
| [Lean](lean.log) | Source rebuild, 11 axiom lists, 2 theorem type comparisons and fresh replay |
| [Paper](paper.log) | Tectonic build, final diagnostics, page count and file digest |
| [Computations](computations.log) | A fresh computation and comparison with the included expected output |

Lean handles finite arrays padded to whole blocks. The strict nonattainment clause, extremizing sequences, the finite-alphabet asymptotic and the extension to side information are proved in the manuscript.

The logs record the local checks. They convey no independent certification. See [reproduction instructions](../docs/reproducibility.md) for the procedure and [theorem map](../docs/theorem-map.md) for a declaration-level account.
