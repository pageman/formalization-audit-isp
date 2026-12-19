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

<!-- CITABLE-BLOCK readme_citable BEGIN -->
## Citable identifier

The bundle is archived and published on Zenodo under the concept record `10.5281/zenodo.25176952`
(https://doi.org/10.5281/zenodo.25176952), which every version of this work shares. **This tree is version
`v1.0.11`** --- the release prepared for the next deposit under that concept record; Zenodo
mints its version DOI when that deposit is published, and writes it into
`venue/bundle_state.json` at that moment.

The latest published version is `v1.0.10`, version DOI `10.5281/zenodo.25245650`
(https://doi.org/10.5281/zenodo.25245650), record at https://zenodo.org/records/25245650. Earlier
versions of the same work stay public with their own DOIs: `10.5281/zenodo.25176953` (`v1.0.0`, before the public-record layer was added), `10.5281/zenodo.25197684` (`v1.0.1`, which carries the link layer, but whose bundled integrity baseline was one edit behind two of its own files), `10.5281/zenodo.25198446` (`v1.0.2`, whose manuscript PDF is byte-identical to the one in v1.0.3), `10.5281/zenodo.25208043` (`v1.0.3`, whose manuscript carried the by-name card addresses), `10.5281/zenodo.25210364` (`v1.0.4`, which corrected them to the identifiers the platform serves), `10.5281/zenodo.25211435` (`v1.0.5`, which added the eleven block estimates as propositions and lemmas), `10.5281/zenodo.25213525` (`v1.0.6`, which added the ten audit propositions as a second section), `10.5281/zenodo.25217583` (`v1.0.7`, the manuscript with a third section added --- the audited construction modelled, and the seventeen consequences it yields; the manuscript's PDF and source are the ones deposited at the venue), `10.5281/zenodo.25225409` (`v1.0.8`, which differs from v1.0.7 only in the bundle's own documents: they recorded the second registry package as awaiting its editorial review after that review had already arrived and rejected it), `10.5281/zenodo.25243355` (`v1.0.9`, whose manuscript PDF is byte-identical to the one in v1.0.7; the record's isVersionOf identifier names the v1.0.8 tree) and `10.5281/zenodo.25245650` (`v1.0.10`, the first version whose manuscript PDF differs from the earlier ones: the human-understanding disclosure reads *some parts*, and the bundle carries CC BY-NC-SA 4.0 for our own material). The paper's `file:line`
anchors name the audited artefacts' commits, which do not move; the bundle's own files are frozen
in each published version's archive, and every archive carries the integrity baseline that lists
the files it carries. This repository grows; the published archives do not.
<!-- CITABLE-BLOCK readme_citable END -->




## The public records

The paper's link layer points at seven public records. Each one answers a different question, and each says what
it does not certify.

| record | where | what it holds |
|---|---|---|
| the bundle | this repository | the checkers, the manifests, the ledgers, the logs, our own Lean, the manuscript's source |
<!-- CITABLE-BLOCK readme_citable_row BEGIN -->
| the citable archive | https://doi.org/10.5281/zenodo.25245650 (`v1.0.10`; the concept record is https://doi.org/10.5281/zenodo.25176952) | the frozen copy of the bundle, with the manuscript's source and PDF. This tree is v1.0.11, the release prepared for the next deposit under the same concept record |
<!-- CITABLE-BLOCK readme_citable_row END -->



| the registry package | https://github.com/pageman/isp-audit-palomar | the Challenge/Solution pair of ten of our own propositions, the Comparator configuration and the self-report |
| the registry's verification run | https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554 | the registry's own public run over that package: conclusion `success`, no error, no warning |
| the second registry package | https://github.com/pageman/isp-audit-construction | the Challenge/Solution pair of seventeen construction-level propositions, the Comparator configuration and the self-report; submitted to the registry on 15 December 2026 and reviewed the same day --- **rejected** on research-interest grounds |
| the registry's run over the second package | https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49435376773 | the registry's own public run over that package: conclusion `success`, no error, no warning |
| the platform copies | https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b and ten sibling pages | eleven machine-checked block estimates, each carrying the status `Proved` |

**There is no registry entry for either package.** For the first one, the registry's editorial review identified
blocking problems, the registry does not register a review that does, and there is no appeal; so there is no
permalink and no badge, and the paper cites the verification run instead. The review's substance is reported in the
paper's section 6, including the one comment that found an error in our own metadata, which was corrected in a
commit after the submitted one. The second package --- seventeen propositions about the audited construction
itself, written to answer that review --- was submitted on 15 December 2026 and verified by the registry's own run.
Its editorial review arrived the same day, at 04:59:19Z, and **rejected it on research-interest grounds**: the
checked estimates leave the construction-specific questions open, and each of the review's four comments names
what a stronger package would have to derive rather than assume. The registry does not register a review that
identifies blocking problems, and we have not registered it, so this package too is cited by its run and not by
a permalink.

## The two audited artefacts

| | artefact A | artefact B |
|---|---|---|
| repository | `anthropics/formal-math`, directory `isp-hilbert-spaces` | `DaidipyaMathur/ISP-LP` |
| commit | `6bb031d7ecd6f25331359cd20e5d4333f389da9b` | `8412216e82c9f065ce9e0a5c9c1fd1cf2d9f6d03` |
| paper source | `paper.tex`, in the directory above | the arXiv source of `arXiv:2612.12033` (`main__1_.tex`) |
| toolchain | Lean 4.34.1, Mathlib `d13f23b7` | Lean 4.34.1, Mathlib `d13f23b7` |

## Running the checks

`venue/README.md` lists every script, every manifest and every environment variable. In short: the checkers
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
fire, and reviewed the findings before they were written. See `venue/AI_USE.md`.

The audited artefacts are the work of their authors, and the priority of their results is theirs. Nothing here is
a claim about the truth of either audited theorem.

## Licence

Our own material is CC BY-SA 4.0 where the Hexagon deposit distributes it and CC BY-NC-SA 4.0 in the citable bundle
published at Zenodo: the repository's licence list offers no non-commercial share-alike option, so the deposit
keeps CC BY-SA 4.0, and the bundle at Zenodo carries the non-commercial share-alike licence. Where the two
differ, the more restrictive terms apply to material taken from the bundle. If the ported copy of the first artefact's modules is added later, it will carry
that project's own `LICENSE` and `NOTICE` verbatim, including the credits for the Mathlib-derived proofs it
tracks; it keeps Apache-2.0 and is not relicensed. See `venue/README.md` for the file-by-file listing.
