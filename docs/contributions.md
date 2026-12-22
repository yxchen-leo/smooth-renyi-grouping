# Contributions and prior work

## Provenance

The question comes from the proposed extension in the [conclusion of the cited paper](https://arxiv.org/pdf/2510.09015v1#page=17).

* Shota Saito and Hamdi Joudeh gave the bound for a group of size two in [Proposition 3, equation (86)](https://arxiv.org/pdf/2510.09015v1#page=10). Their [concluding discussion](https://arxiv.org/pdf/2510.09015v1#page=17) motivates the extension addressed here.
* Koga’s Theorem 1 identifies the optimal truncation, restated in [Saito and Joudeh, Lemma 3](https://arxiv.org/pdf/2510.09015v1#page=5). The manuscript recalls the argument and the Lean proof uses finite mass transfers.
* [Shigeaki Kuzuoka](https://arxiv.org/abs/1810.09070v2) gives the conditional entropy convention used for the joint budget. [Igal Sason](https://doi.org/10.3390/e20120896) studies majorization bounds for optimizing deterministic mappings. In the present problem the map is fixed by the ordered blocks.

The contributions examined here are the optimal coefficient at each fixed error level, the exact range of the extension, the example, the description of approaching sequences, the finite-alphabet loss and the extension with side information. No claim is made to the original two-symbol inequality, the standard truncation rule or the earlier definitions.

See [the paper's bibliography](../paper/references.tex) for publication details. A literature comparison can identify predecessors and overlap. It cannot exclude every unpublished or independent proof.

## Authorship and tools

Chen Yanxi is the named author and repository maintainer. OpenAI Codex contributed substantially to derivation and optimization of the bound, examples, asymptotic analysis, Lean development, computation, checking and writing. The first standalone edition used OpenAI Codex (GPT-6). No more specific model identifier is asserted for the earlier source notes.

OpenAI Codex (`gpt-6.3-astra`) assisted with the 20 and 22 December revisions, including the added Lean proofs, comparison with the source paper, editing and reproduction checks. The revision of 22 December formalizes the finite-alphabet asymptotic and uses a fixed slack factor in its proof. See the [formal coverage](theorem-map.md).

The original build script adapted the author's [earlier implementation](https://github.com/yxchen-leo/planar-cosine-sums/tree/v1.1.0). This edition adapts the build and verification scripts from [trace-tilting-inequality](https://github.com/yxchen-leo/trace-tilting-inequality/tree/eca506d47983922b3737fdad703def2083ba4dbf/scripts), including a margin test derived from [A279609-RH](https://github.com/yxchen-leo/A279609-RH/blob/935606b12daa1a8d38fb6daa96f4f42a45f05b3d/scripts/check_pdf.py). Mathlib and Lean are external dependencies. The [software notice](../NOTICE) and [paper rights statement](../paper/RIGHTS.md) describe the terms of reuse.
