# Reproducing repository release v1.0.1

Use the repository root as the working directory. Commands use `python` for Python 3.10 or later, with the standard library only. On systems where it is called `python3`, substitute that command. Use a clean checkout with LF line endings. On Windows a short checkout path is helpful.

## Lightweight tests

```sh
python -B scripts/verify_all.py --quick
```

The [CI workflow](../.github/workflows/verify.yml) runs this command. It checks the recorded files, the PDF header and end marker, TeX inputs, Lean inventory, example output and TeX packaging. The SHA-256 file serves as a consistency check. Obtain it from a trusted copy of the release.

## Lean rebuild and replay

Install Git and [elan](https://github.com/leanprover/elan). This project pins Lean 4.34.1 and [Mathlib d13f23b723b8](https://github.com/leanprover-community/mathlib4/tree/d13f23b723b8a846827a245b89c10fc7d3f11612). Keep [lake-manifest.json](../lean/lake-manifest.json) unchanged. Fetch pinned dependencies and their build cache, then run

```sh
cd lean
lake exe cache get
cd ..
python -B scripts/check_lean.py
```

With prebuilt checkouts one can omit the download. Pass `--mathlib PATH` for the Mathlib checkout and `--packages PATH` for the directory containing the other dependency checkouts. Pass `--lean-bin PATH` to select the directory containing `lean` and `leanchecker` and `--tmp PATH` to select an existing temporary parent. The recorded run used these options. The script checks the Git revisions of all 9 packages. Use clean dependencies and matching build products.

1. [check_lean.py](../scripts/check_lean.py) compiles the 12 local modules in [dependency order](../lean/replay.json) with `lean` into a new temporary directory. The build uses precompiled Lean and Mathlib dependencies.
2. It inspects `#print axioms` for each of the 11 declarations. Only `propext`, `Quot.sound` and `Classical.choice` are permitted. The intentional holes in the specification are outside this closure.
3. [CheckTypes.lean](../scripts/CheckTypes.lean) loads two separate environments. It checks the universe parameter lists and kernel type expressions of every theorem named in [comparator.json](../lean/comparator.json) and checks separation of the modules. This is a local type comparison. Mathematical interpretation of the shared definitions is covered in the [theorem map](theorem-map.md).
4. The script runs `leanchecker -v --fresh Audit` on the solution closure. A successful run ends in `PASS fresh replay including the solution and its dependency closure`. Use `--verbose` for compiler diagnostics.

The replay can require substantial memory and disk space. The recorded run used the pinned dependency builds. Regenerating the Mathlib cache, validating the published paper arguments and obtaining independent review are separate tasks.

## Computations

```sh
python -B scripts/check_computations.py
```

The finite tests compare 44,001 prefix sums and check 7,560 grouping identities. An integer inequality verifies the four-letter violation. The Decimal values illustrate the asymptotic on a particular family. They do not compute finite-alphabet maxima. The driver compares stdout with [the expected output](../computations/expected.txt).

## Paper and source archive

Use Tectonic, or XeLaTeX with the AMS classes, geometry, mathtools, booktabs, microtype, xcolor, hyperref. See [macros.tex](../paper/macros.tex). For an offline Tectonic run after the bundles have been cached, add `--cached` to the build command.

```sh
python -B scripts/build_paper.py
python -B scripts/package_arxiv.py
```

These commands write `build/SmoothGrouping.pdf` and `build/paper-source.zip`. They leave the [distributed PDF](../output/pdf/SmoothGrouping.pdf) intact. The archive contains the TeX inputs with `main.tex` at its root. The script performs no upload. Engine versions, fonts and timestamps can change PDF bytes.

## Combined run

After the dependencies above are installed, `python -B scripts/verify_all.py` combines the checks, PDF build and Lean replay. The independent commands allow each part to be inspected separately.
