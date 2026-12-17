"""Compare a fresh run, using the current Python interpreter, with the fixture."""
import difflib
from pathlib import Path
import subprocess
import sys


def check():
    where = Path(__file__).resolve().parents[1] / "computations"
    cmd = [sys.executable, "-I", "-B", "-c",
           "import runpy,sys;sys.path.insert(0,'.');runpy.run_path('check.py',run_name='__main__')"]
    p = subprocess.run(cmd, cwd=where, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    if p.returncode or p.stderr:
        raise SystemExit((p.stdout + p.stderr).decode("utf-8", "replace")[-1600:])
    wanted = (where / "expected.txt").read_text(encoding="utf-8").splitlines()
    got = p.stdout.decode("utf-8").splitlines()
    if not got or got != wanted:
        raise SystemExit("\n".join(difflib.unified_diff(wanted, got, "expected", "actual")))
    print("\n".join(got))
    print("PASS computation output agrees with the checked-in values")


if __name__ == "__main__":
    check()
