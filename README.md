# formalization-audit-isp

The audit bundle for **"Auditing AI-generated Lean 4 formalizations: a layered method, applied to two claimed
counterexamples to the invariant subspace problem"**.

This repository holds the *instrument*: the checkers that produced every number in the paper, the manifests
they check, the ledgers of falsification probes, the logs of the kernel-level runs, our own Lean propositions,
and the manuscript's source. It is the citable half of the argument: every claim the paper makes that can be
checked without a proof assistant comes with a checker that can fail.

**What this repository does not contain.** It does not contain either audited artefact: both are public and are
cited by commit, and their mathematics is theirs. It does not contain the ported copy of the first artefact's
modules — that lands here when the port is finished, with the original `LICENSE` and `NOTICE` intact. It contains
no credentials and no raw session transcripts.

## Citable identifier

The bundle is archived and published on Zenodo: **version DOI `10.5281/zenodo.25176953`**
(https://doi.org/10.5281/zenodo.25176953), concept DOI `10.5281/zenodo.25176952`. The record carries the manuscript's PDF as its
preview, the TeX source, the two Hexagon upload archives exactly as deposited, and the bundle tree of this
repository as one archive. The bundle content is pinned at commit
`f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439`, which is the commit every `file:line` anchor in the paper names.

## The two audited artefacts

| | artefact A | artefact B |
|---|---|---|
| repository | `anthropics/formal-math`, directory `isp-hilbert-spaces` | `DaidipyaMathur/ISP-LP` |
| commit | `6bb031d7ecd6f25331359cd20e5d4333f389da9b` | `8412216e82c9f065ce9e0a5c9c1fd1cf2d9f6d03` |
| paper source | `paper.tex`, in the directory above | the arXiv source of `arXiv:2612.12033` (`main__1_.tex`) |
| toolchain | Lean 4.34.1, Mathlib `d13f23b7` | Lean 4.34.1, Mathlib `d13f23b7` |

## Running the checks

`bundle/README.md` lists every script, every manifest and every environment variable. In short: the checkers
read their roots from the environment (`HEXAGON_ARTEFACT_ROOT`, `HEXAGON_PAPER`, `HEXAGON_ARTEFACT_B_ROOT`,
`HEXAGON_PAPER_B`, `HEXAGON_MATHLIB_ROOT`, `HEXAGON_DECL_INDEX`, `HEXAGON_MANIFEST`), so they can be run against
a reader's own checkouts; each script's docstring gives its invocation and its exit-status convention.

Artefact A: 74 rows, 74 exact anchors, 74 verified paper references, all six negative controls detected, 74 of 74
rows load-bearing — concordance holds. Artefact B: 13 rows, 13 exact anchors, 13 verified references, all six
controls detected, 13 of 13 load-bearing — concordance holds. The claim scanner reports 16 files with an import
closure of 13 for artefact A and 18 with a closure of 14 for artefact B, a `sorry` outside each closure and none
inside it, no axiom or opaque declarations, and a planted-file control that must fire.

The kernel-level checks need the pinned Lean toolchain and about 4.3 GB of resident memory per elaboration, so
they must be run one file at a time; the scripts here do that for you.

## Provenance and attribution

The checkers, the ledgers, the logs and the manuscript were produced by an AI system working under human
supervision; the human in the loop set the scope, required every checker to carry negative controls that must
fire, and reviewed the findings before they were written. See `bundle/AI_USE.md`.

The audited artefacts are the work of their authors, and the priority of their results is theirs. Nothing here is
a claim about the truth of either audited theorem.

## Licence

Our own material is CC BY-SA 4.0. If the ported copy of the first artefact's modules is added later, it will carry
that project's own `LICENSE` and `NOTICE` verbatim, including the credits for the Mathlib-derived proofs it
tracks; it keeps Apache-2.0 and is not relicensed. See `bundle/README.md` for the file-by-file listing.
