# Finite computations

From the repository root run `python scripts/check_computations.py`. It runs [check.py](check.py) and compares the output with [expected.txt](expected.txt).

For Example 1.2 multiply the two sides of (1.3) by 531444. The sixth root of 531443 exceeds 9, so the scaled left side exceeds 1,000,000. The other side equals 924,660. The script checks the integer arithmetic and the two consecutive integers bracketing the unit-rho threshold.

For each decreasing integer input of length one through six with entries in the range zero through three, enumerate all coordinatewise admissible integer competitors. At the total mass of each competitor, compare its decreasing rearrangement with the prefix truncation. This gives 44,001 comparisons of vectors of partial sums, including zero mass. Separately test that grouping and truncation commute for every integer budget from one through the total mass and block sizes one through five. This gives 7,560 identities.

The final rows evaluate the family of Example 3.2 at five sizes for each error level. The program uses 70-digit decimal arithmetic. The paper rounds the first four values per row to six decimal places. They describe the given construction. Optimality at a fixed size does not follow from the table.

[Scope](https://github.com/yxchen-leo/smooth-renyi-grouping/blob/v1.1.0/docs/theorem-map.md) · [Example in Lean](../lean/Grouping.lean)

[Illustration](../lean/Illustration.lean) independently proves all eight rounded results in Example 3.2 using rational bounds. The two additional runs at $N=10^{12}$ are outside that Lean table.
