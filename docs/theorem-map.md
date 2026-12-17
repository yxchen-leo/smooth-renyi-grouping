# Paper and Lean correspondence

[Paper](../output/pdf/SmoothGrouping.pdf) · [Solution](../lean/Solution.lean) · [Axiom audit](../lean/Audit.lean) · [Rebuild log](../verification/lean.log)

## Reading the statement

[GroupingSpec.lean](../lean/GroupingSpec.lean) defines the smoothing infimum, the base-two logarithm and the unrenormalized retained budget. Sorting means `Antitone` on the lexicographic block index. The array size is a positive multiple of $B$. An incomplete last block can be padded with zeros. In a feasible subprobability those additional coordinates must vanish.

The least-coefficient theorem quantifies over all such finite sizes at each fixed error level. It does not assert equality for a finite source.

## Audited declarations

The first 2 rows give the public interface. The remaining rows identify declarations used to check the argument and examples.

| Paper or role | Module | Lean declaration |
|---|---|---|
| Theorem 1.1, least coefficient in the entropy inequality | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.optimum` |
| Theorem 1.1, necessary and sufficient condition for (1.3) | [Solution](../lean/Solution.lean) | `SmoothGroupingClaim.criterion86` |
| Theorem 1.1, sharp logarithmic coefficient | [GroupingOptimal](../lean/GroupingOptimal.lean) | `EntropyGrouping.entropy_least` |
| Theorem 1.1, criterion for equation (86) | [GroupingEntropy](../lean/GroupingEntropy.lean) | `EntropyGrouping.equation_86_iff` |
| Passage from logarithms to powers | [GroupingEntropy](../lean/GroupingEntropy.lean) | `EntropyGrouping.exponentiate_entropy` |
| Power form with fixed smoothing | [GroupingFixed](../lean/GroupingFixed.lean) | `EntropyGrouping.smooth_least_coefficient` |
| Homogeneous optimum | [GroupingSharp](../lean/GroupingSharp.lean) | `EntropyGrouping.least_coefficient` |
| Block estimate | [GroupingBound](../lean/GroupingBound.lean) | `EntropyGrouping.grouped_bound` |
| Example 1.2, probabilities | [Grouping](../lean/Grouping.lean) | `EntropyGrouping.law` |
| Example 1.2, block size | [Grouping](../lean/Grouping.lean) | `EntropyGrouping.group_size` |
| Example 1.2, violation | [Grouping](../lean/Grouping.lean) | `EntropyGrouping.violates_86` |

## Boundary of the formalization

Lean handles finite arrays padded to whole blocks. The strict nonattainment clause, extremizing sequences, the finite-alphabet asymptotic and the extension to side information are proved in the manuscript.

[Challenge.lean](../lean/Challenge.lean) is a specification with 2 intentional placeholders. The proof imports no such file. The type comparison reads the two compiled environments independently. See [reproduction instructions](reproducibility.md) for how to repeat it.
