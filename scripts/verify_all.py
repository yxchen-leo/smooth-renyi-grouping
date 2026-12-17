"""Run the lightweight release tests, then optionally the paper and Lean rebuilds."""
import argparse
from pathlib import Path
import subprocess
import sys


ROOT = Path(__file__).resolve().parents[1]


def call(script, *args):
    print("Running", script, flush=True)
    subprocess.run([sys.executable, "-B", ROOT / "scripts" / script, *args],
                   cwd=ROOT, check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--quick", action="store_true",
                        help="No TeX or Lean compilation, only release and computation checks")
    parser.add_argument("--cached", action="store_true", help="Only cached Tectonic inputs")
    for opt in ("--mathlib", "--packages", "--lean-bin", "--tmp"):
        parser.add_argument(opt, type=Path)
    opts = parser.parse_args()
    call("verify_release.py")
    call("check_computations.py")
    call("package_arxiv.py")
    if opts.quick:
        print("PASS quick checks. Lean and TeX compilers were not run.")
        return
    call("build_paper.py", *(["--cached"] if opts.cached else []))
    args = []
    for k in ("mathlib", "packages", "lean_bin", "tmp"):
        value = getattr(opts, k)
        if value:
            args.extend(["--" + k.replace("_", "-"), str(value.resolve())])
    call("check_lean.py", *args)
    print("PASS full checks")


if __name__ == "__main__":
    main()
