# Proof outline

[Read the complete proofs](../output/pdf/SmoothGrouping.pdf) · [Map to Lean](theorem-map.md)

## 1. Truncate before grouping

Keep the first $s$ units of mass in decreasing order. The partial sums at multiples of $B$ agree with those of the grouped truncation. Concavity then computes both smooth entropies from the same retained vector $q$. The truncation step uses Koga's majorization argument.

## 2. Reduce the ratio to one coordinate

Normalize $q_i^{1/d}$ to have sum one. Write $r_j$ for the $\ell^d$ norm in block $j$, and $L_j$ for its sum. The ratio of interest is $(\sum r_j)^d-\sum r_j^d$. Decreasing order gives

$$
 k(L_j-r_j)\ge (1-k)r_{j+1}.
$$

Summing and writing $a=r_1$ gives the upper envelope $(k+(1-k)a)^d-a^d$. Maximizing it yields Theorem 1.1. A first atom followed by a long flat tail approaches the envelope. Distributing the discarded mass over sufficiently many smaller letters preserves order at a prescribed smoothing level.

## 3. Keep the terms lost in the upper bound

The difference between the envelope and the ratio separates the block slack from the power sum of the tail. Proposition 2.2 characterizes convergence to the optimum. In Theorem 3.1 write the tail as a nonnegative combination of decreasing step vectors. A full block of a step vector contributes no excess over its scaled mass. Bounding the last partial block gives [estimate (3.3)](../lean/GroupingGain.lean). The paper then compares both lower and upper bounds for the loss. Under an input size constraint, the discarded mass has to fit below the retained entries. This accounts for the change of exponent from $\min(1,\rho)$ at zero error to $\min(1,\rho)/(1+\rho)$ at any fixed positive error for $B>1$.

## 4. Allocate the error across side information

Choose one retained joint array and fix its row masses. In each row, prefix truncation at its own retained mass minimizes the power sum. Apply the grouping inequality to each such row, then sum. A row of mass zero contributes zero. Constant side information recovers the sharp lower bound. Corollary 4.1 uses Kuzuoka's joint budget convention.

## Numerical and finite checks

The finite tests compare the prefixes of 44,001 competitors and check 7,560 grouping identities. An integer inequality verifies the four-letter violation. The Decimal values illustrate the asymptotic on a particular family. They do not compute finite-alphabet maxima. See [the code](../computations/check.py) and [the recorded output](../verification/computations.log).
